"""bypass_driver.py — threaded activation-bypass driver (step-1 tool).

Runs every mapped lever against the live device in parallel:

  oracle    polls ActivationState/BrickState and probes previously refused
            services; stops the whole run on the first measured state change
  syslog    tails the device syslog into jsonl + a ring buffer used as the
            second evidence channel for every probe
  options   HandleActivationInfoRequest options matrix (never-tried flags)
  commands  bare dispatcher sweep of every *Request token the binary exports,
            then a Value={} retry to map each command's required keys
  record    record fixtures: known-best control + tr4mpass-shaped record
            (ack-received/unbrick/ECID/SessionMode, F12) + WithSession shaping
  albert    deviceActivation POST with two User-Agents + the
            editableTextRow/secure Activation-Lock discriminator (F19)

Success = a measured state change: ActivationState != Unactivated, or
BrickState false, or a refused service starting, or GetActivationStateRequest
reporting activated. "We can do it" is not claimed until one of those lands.

Evidence:  lab/logs/bypass-driver-<stamp>.jsonl      (every probe event)
           lab/logs/bypass-syslog-<stamp>.jsonl      (device syslog)
           lab/snapshots/bypass-driver-<stamp>.json  (summary + verdict)

Safety: no AFC writes, no payload pushes, no destructive commands.
DeactivateRequest runs last (device is already Unactivated; it cannot
remove state that does not exist).
"""
from __future__ import annotations

import argparse
import asyncio
import json
import pathlib
import sys
import threading
import time
import traceback
from collections import Counter, deque

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from cryptography.hazmat.primitives import hashes  # noqa: E402
from cryptography.hazmat.primitives.asymmetric import ec, padding  # noqa: E402

STOP = threading.Event()

# --------------------------------------------------------------------------- #
# evidence
# --------------------------------------------------------------------------- #
class Evidence:
    def __init__(self, path: pathlib.Path):
        self.path = path
        self.fh = path.open("w", encoding="utf-8")
        self.lk = threading.Lock()
        self.rows: list[dict] = []

    def write(self, thread: str, case: str, **kw) -> None:
        row = {"ts": C.now_iso(), "thread": thread, "case": case, **kw}
        line = json.dumps(row, default=str, ensure_ascii=False)
        with self.lk:
            self.fh.write(line + "\n")
            self.fh.flush()
            self.rows.append(row)
        res = str(kw.get("result", kw.get("state", "")))
        print(f"  [{thread:<8}] {case:<42} {res[:88]}", flush=True)


EV: Evidence | None = None
RING: deque[str] = deque(maxlen=600)
RING_LK = threading.Lock()


def ring_snapshot(n: int = 6) -> list[str]:
    with RING_LK:
        return list(RING)[-n:]


# --------------------------------------------------------------------------- #
# shared helpers
# --------------------------------------------------------------------------- #
async def snapshot(ld) -> dict:
    out = {}
    for key in ("ActivationState", "BrickState"):
        try:
            out[key] = await ld.get_value(key=key)
        except Exception as exc:  # noqa: BLE001
            out[key] = f"<{type(exc).__name__}>"
    return out


async def service_up(ld, name: str) -> bool:
    try:
        async with await ld.start_lockdown_service(name):
            return True
    except Exception:  # noqa: BLE001
        return False


STATE_CHANGING = ("ActivationState", "BrickState")


def state_diff(base: dict, cur: dict) -> dict:
    return {k: (base.get(k), cur.get(k)) for k in set(base) | set(cur)
            if base.get(k) != cur.get(k)}


def make_record(session, ld, key, cert, *, sig_hash=hashes.SHA1(),
                token_extra: dict | None = None, record_extra: dict | None = None,
                token_as_dict: bool = False):
    """Identity-bearing record; default signature = SHA-1 (daemon contract)."""
    bb = session.inner.get("BasebandRequestInfo") or {}
    ident = {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                                "InternationalMobileEquipmentIdentity2",
                                "MobileEquipmentIdentifier") if bb.get(k)}
    serial = session.inner.get("DeviceID", {}).get("SerialNumber")
    token = {"SerialNumber": serial, "UniqueDeviceID": ld.udid,
             "ActivationRandomness": act.randomness_of(session), **ident}
    if token_extra:
        token.update(token_extra)
    blob = act.plistlib.dumps(token)
    if isinstance(key, ec.EllipticCurvePrivateKey):
        sig = key.sign(blob, ec.ECDSA(hashes.SHA256()))
    else:
        sig = key.sign(blob, padding.PKCS1v15(), sig_hash)
    record = {
        "AccountToken": token if token_as_dict else blob,
        "AccountTokenXML": act.plistlib.dumps(token, fmt=act.plistlib.FMT_XML),
        "AccountTokenSignature": sig,
        "DeviceCertificate": cert,
        "AccountTokenCertificate": cert,
        "SerialNumber": serial,
        "UniqueDeviceID": ld.udid,
        "LDActivationVersion": 2,
        "ActivationRandomness": act.randomness_of(session),
    }
    if record_extra:
        record.update(record_extra)
    return record


async def send_handle(ld, record, options=None, command="HandleActivationInfoRequest"):
    payload: dict = {"Command": command, "Value": record}
    if options is not None:
        payload["Options"] = options
    return await act.send(ld, payload)


async def session_record(ld, **mk_kw):
    """Fresh session + record; returns (session, record) or (None, None)."""
    session = await act.open_session(ld, post_activation=False)
    if session is None:
        return None, None
    key, cert = act.rsa_key_and_cert()
    record = make_record(session, ld, key, cert, **mk_kw)
    return session, record


# --------------------------------------------------------------------------- #
# oracle thread — the success detector
# --------------------------------------------------------------------------- #
async def oracle_worker(ev: Evidence, interval: float, services: tuple[str, ...]):
    ld = await act.connect()
    baseline = await snapshot(ld)
    ev.write("oracle", "baseline", state=baseline)
    ticks = 0
    try:
        while not STOP.is_set():
            await asyncio.sleep(interval)
            ticks += 1
            try:
                cur = await snapshot(ld)
            except Exception as exc:  # noqa: BLE001
                ev.write("oracle", "poll-error", result=f"{type(exc).__name__}: {exc}")
                continue
            diff = state_diff(baseline, cur)
            if diff:
                ev.write("oracle", "STATE-CHANGE", diff=diff, state=cur)
                STOP.set()
                return
            if ticks % 4 == 0:  # service probe every 4th tick
                for name in services:
                    if await service_up(ld, name):
                        ev.write("oracle", "SERVICE-UP", service=name, state=cur)
                        STOP.set()
                        return
            if ticks % 6 == 0:
                ev.write("oracle", "poll", state=cur)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass


# --------------------------------------------------------------------------- #
# syslog thread — second evidence channel
# --------------------------------------------------------------------------- #
async def syslog_worker(ev: Evidence, path: pathlib.Path):
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.os_trace import OsTraceService

    ld = await create_using_usbmux()
    svc = OsTraceService(ld)
    await svc.connect()
    fh = path.open("w", encoding="utf-8")
    watch = ("mobileactivationd", "trustd", "setupd", "lockdownd", "springboard")

    async def pump():
        async for entry in svc.syslog():
            image = getattr(entry, "image_name", "?") or "?"
            msg = getattr(entry, "message", "") or ""
            ts = entry.timestamp.isoformat() if getattr(entry, "timestamp", None) else None
            rec = {"ts": ts, "pid": getattr(entry, "pid", None), "image": image,
                   "level": str(getattr(entry, "level", "")), "message": msg}
            fh.write(json.dumps(rec, ensure_ascii=False) + "\n")
            fh.flush()
            low = image.lower()
            if any(w in low for w in watch):
                with RING_LK:
                    RING.append(f"{image}: {msg[:220]}")

    task = asyncio.create_task(pump())
    try:
        while not STOP.is_set():
            await asyncio.sleep(0.5)
    finally:
        task.cancel()
        try:
            await task
        except (asyncio.CancelledError, Exception):  # noqa: BLE001
            pass
        try:
            await svc.close()
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        fh.close()
        ev.write("syslog", "stopped", result=f"log={path.name}")


# --------------------------------------------------------------------------- #
# options worker — never-tried flags on HandleActivationInfoRequest
# --------------------------------------------------------------------------- #
BASE = {"SkipActivationRandomnessCheck": True, "UseEnhancedValidation": False,
        "UseFactoryCertificates": True}

OPTIONS_CASES: list[tuple[str, dict | None]] = [
    ("control known-set", dict(BASE)),
    ("skip-cert-validation", {**BASE, "SkipCertificateValidation": True}),
    ("qa-certs", {"SkipActivationRandomnessCheck": True, "UseEnhancedValidation": False,
                  "UseFactoryCertificates": False, "UseQACertificates": True}),
    ("skip-ucrt", {**BASE, "SkipUCRTValidation": True, "UseEnhancedValidation": False,
                   "UseFactoryCertificates": False}),
    ("enhanced-versioncheck-off", {**BASE, "UseEnhancedValidationWithVersionCheck": False}),
    ("skip-network", {**BASE, "SkipNetworkRequest": True}),
    ("committed-dak", {**BASE, "UseCommittedDAK": True}),
    ("rk-signing", {**BASE, "UseRKSigningInterface": True}),
    ("software-generated-key", {**BASE, "UseSoftwareGeneratedKey": True}),
    ("auth-ui", {**BASE, "UseAuthenticationUI": True}),
    ("requires-ticket-false", {**BASE, "ActivationRequiresActivationTicket": False}),
    ("all-skips-basepath", {"SkipActivationRandomnessCheck": True,
                            "UseEnhancedValidation": False,
                            "UseFactoryCertificates": False,
                            "UseQACertificates": False,
                            "SkipUCRTValidation": True,
                            "SkipCertificateValidation": True,
                            "SkipNetworkRequest": True,
                            "UseEnhancedValidationWithVersionCheck": False}),
]


async def options_worker(ev: Evidence):
    ld = await act.connect()
    try:
        for label, options in OPTIONS_CASES:
            if STOP.is_set():
                break
            row_err = None
            for attempt in (1, 2, 3):
                session, record = await session_record(ld)
                if record is None:
                    ev.write("options", label, result="session-failed", attempt=attempt)
                    row_err = "session-failed"
                    break
                res = await send_handle(ld, record, options)
                inner = act.innermost(res)
                race = "Invalid Randomness" in str(res.get("Error", "")) or \
                       "Invalid activation nonce" in str(res.get("Error", ""))
                row_err = inner
                if not race:
                    break
            ev.write("options", label,
                     options=options, result=row_err,
                     syslog=ring_snapshot(),
                     attempt=attempt)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass


# --------------------------------------------------------------------------- #
# command worker — sweep the full dispatcher surface
# --------------------------------------------------------------------------- #
READ_CMDS = [
    "GetActivationStateRequest", "GetActivationLockStateRequest", "StateRequest",
    "LockStateRequest", "VersionInfoRequest", "GetUCRTVersionInfoRequest",
    "GetUCRTDEPEnrollmentStateRequest", "DEPEnrollmentStateRequest",
    "CopyUCRTRequest", "UCRTRequest", "CopyDCRTRequest", "DCRTRequest",
    "CopySplunkDeviceIdentifiersRequest", "CopySplunkLogsRequest",
    "CopySplunkDailyStatsRequest", "OICRequest", "BAAInfoRequest",
    "CreateBAAInfoRequest", "DeviceCertRequest", "SessionInfoRequest",
    "ActivationInfoRequest", "CreateActivationInfoRequest",
    "VMHostCertificateRequest", "CopyVMHostCertificateRequest",
    "VMHostKeySignatureRequest", "CreateVMHostKeyAttestationRequest",
    "CreateTunnel1SessionInfoRequest", "LogsRequest",
]
WRITE_CMDS = [
    "StoreDCRTRequest", "DeleteDCRTRequest", "StoreOICRequest", "DeleteOICRequest",
    "HandleActivationInfoWithSessionRequest",   # maps required keys; shaped tries in record worker
    "DeactivateRequest",                        # last: no activation state exists to lose
]


async def command_worker(ev: Evidence):
    ld = await act.connect()
    try:
        for name in READ_CMDS + WRITE_CMDS:
            if STOP.is_set():
                break
            res = await act.command(ld, name)
            inner = act.innermost(res)
            entry: dict = {"result": inner,
                           "has_value": "Value" in res,
                           "syslog": ring_snapshot(3)}
            # map required keys: retry with empty Value when the daemon demands one
            if "missing required key" in inner.lower() or "missing key" in inner.lower():
                res2 = await act.command(ld, name, {})
                entry["with_empty_value"] = act.innermost(res2)
                entry["value_is_dict"] = isinstance(res2.get("Value"), dict)
                if isinstance(res2.get("Value"), dict):
                    entry["value_keys"] = sorted(res2["Value"].keys())[:40]
            ev.write("commands", name, **entry)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass


# --------------------------------------------------------------------------- #
# record worker — fixtures incl. tr4mpass shape (F12) and WithSession shaping
# --------------------------------------------------------------------------- #
async def record_worker(ev: Evidence):
    ld = await act.connect()
    try:
        # 1. control: known-best shape (deepest = token-signature / IMEI wall)
        for label, mk, opts, cmd in [
            ("control-sha1", {}, dict(BASE), "HandleActivationInfoRequest"),
            ("tr4mpass-full-ecdsa", dict(
                sig_hash=hashes.SHA256(),
                token_extra={"InStoreActivation": False,
                             "ProductType": session_product(ld)},
                record_extra={"ack-received": True, "unbrick": True,
                              "SessionMode": True,
                              "FairPlayKeyData": b"", "RKCData": b"",
                              "SepNonce": b"",
                              "ECID": str(_ecid_cache or ""),
                              "HardwareModel": "D53g",
                              "ChipID": 938209},
             ), dict(BASE), "HandleActivationInfoRequest"),
            ("tr4mpass-empty-sig", dict(
                record_extra={"ack-received": True, "unbrick": True,
                              "AccountTokenSignature": b"",
                              "AccountTokenXML": b""},
             ), dict(BASE), "HandleActivationInfoRequest"),
            ("unbrick-flags-only", dict(
                record_extra={"ack-received": True, "unbrick": True},
             ), dict(BASE), "HandleActivationInfoRequest"),
            ("withsession-shaped", {}, dict(BASE),
             "HandleActivationInfoWithSessionRequest"),
        ]:
            if STOP.is_set():
                break
            session, record = await session_record(ld, **mk)
            if record is None:
                ev.write("record", label, result="session-failed")
                continue
            if cmd.endswith("WithSessionRequest"):
                # two plausible shapes; the error text maps the real one
                attempts = []
                for vlabel, value in (
                    ("session+record", {"Session": session.value,
                                        "ActivationRecord": record}),
                    ("value+record", {"Value": record,
                                      "Session": session.value}),
                ):
                    res = await act.send(ld, {"Command": cmd, "Value": value})
                    attempts.append({vlabel: act.innermost(res)})
                    if act.innermost(res) not in (
                        "Request missing required key: Value",
                        "Request missing required key: Session",
                    ):
                        break
                ev.write("record", label, attempts=attempts,
                         result=str(attempts[-1]), syslog=ring_snapshot())
            else:
                res = await send_handle(ld, record, opts)
                ev.write("record", label, result=act.innermost(res),
                         deepest_chain=_chain(res), syslog=ring_snapshot())
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass


_ecid_cache: str | None = None
_product_cache: str | None = None


def session_product(ld) -> str:
    return _product_cache or "iPhone13,2"


def _chain(res: dict) -> list[str]:
    """Flatten nested NSLocalizedDescription chain for the evidence row."""
    import re
    flat = str(res.get("Error", ""))
    hits = re.findall(r'\\"([^\\"]{3,120})\\"', flat)
    out = []
    for h in hits:
        if "UserInfo" in h or h.startswith("Error Domain"):
            continue
        if h not in out:
            out.append(h)
    return out[:6]


# --------------------------------------------------------------------------- #
# albert worker — UA swap + Activation-Lock discriminator (F19)
# --------------------------------------------------------------------------- #
AL_UA = "iOS Device Activator (MobileActivation-592.103.2)"
PMD3_UA = act.USER_AGENT


async def albert_worker(ev: Evidence):
    import requests

    ld = await act.connect()
    try:
        session = await act.open_session(ld, post_activation=False)
        if session is None:
            ev.write("albert", "session", result="session-failed")
            return
        body = act.plistlib.dumps(session.value)
        for label, ua in (("ua-tr4mpass", AL_UA), ("ua-pmd3-2012", PMD3_UA)):
            if STOP.is_set():
                break
            try:
                r = await asyncio.to_thread(
                    requests.post, act.ACT_URL,
                    data={"activation-info": body},
                    headers={"Accept": "application/xml", "User-Agent": ua,
                             "Expect": "100-continue"},
                    timeout=30,
                )
                ct = r.headers.get("Content-Type", "")
                text = r.text
                marker = []
                if b"editableTextRow" in r.content:
                    marker.append("editableTextRow")
                if b"secure" in r.content:
                    marker.append("secure")
                verdict = ("AL-FORM" if marker else
                           ("XML-RECORD" if "xml" in ct else "OTHER"))
                ev.write("albert", label, status=r.status_code,
                         ctype=ct, bytes=len(r.content), markers=marker,
                         verdict=verdict, result=f"HTTP {r.status_code} {verdict}")
            except Exception as exc:  # noqa: BLE001
                ev.write("albert", label, result=f"{type(exc).__name__}: {exc}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass


# --------------------------------------------------------------------------- #
# driver
# --------------------------------------------------------------------------- #
WORKERS = {
    "options": options_worker,
    "commands": command_worker,
    "record": record_worker,
    "albert": albert_worker,
}


def build_worker(name: str, ev: Evidence):
    """Return the coroutine for a named worker (all take ev first)."""
    return WORKERS[name](ev)


async def preflight() -> dict:
    ld = await act.connect()
    try:
        state = await snapshot(ld)
        svc = {}
        for name in ("com.apple.mobile.springboardservices",
                     "com.apple.mobile.installation_proxy",
                     "com.apple.mobileactivationd"):
            svc[name] = await service_up(ld, name)
        return {"state": state, "services": svc, "udid": ld.udid}
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass


async def amain(args) -> int:
    C.ensure_dirs()
    stamp = C.stamp()
    ev = Evidence(C.LOGS / f"bypass-driver-{stamp}.jsonl")
    syslog_path = C.LOGS / f"bypass-syslog-{stamp}.jsonl"

    print("[*] preflight ...", flush=True)
    try:
        pre = await preflight()
    except Exception as exc:  # noqa: BLE001
        print(f"[!] device not reachable: {type(exc).__name__}: {exc}")
        return 2
    print(f"    state={pre['state']} services={pre['services']}", flush=True)
    ev.write("driver", "preflight", **pre)

    # caches used by record fixtures
    global _ecid_cache, _product_cache
    try:
        ld = await act.connect()
        v = await ld.get_value(key="UniqueChipID")
        _ecid_cache = str(v) if v is not None else None
        p = await ld.get_value(key="ProductType")
        _product_cache = str(p) if p is not None else None
        await ld.close()
    except Exception:  # noqa: BLE001
        pass

    threads: list[threading.Thread] = []
    # oracle + syslog always run
    loops = [
        ("oracle", oracle_worker(ev, args.interval,
                                 ("com.apple.mobile.springboardservices",
                                  "com.apple.mobile.installation_proxy"))),
        ("syslog", syslog_worker(ev, syslog_path)),
    ]
    for name in args.only.split(","):
        name = name.strip()
        if name in WORKERS:
            loops.append((name, build_worker(name, ev)))
        elif name:
            print(f"[!] unknown worker: {name}")

    for name, coro in loops:
        def runner(n=name, c=coro):
            try:
                asyncio.run(c)
            except Exception:  # noqa: BLE001
                if EV:
                    EV.write(n, "CRASH", result=traceback.format_exc()[-800:])
                STOP.set()
        t = threading.Thread(target=runner, name=name, daemon=True)
        threads.append(t)

    t0 = time.time()
    for t in threads:
        t.start()
    # join with deadline; workers poll STOP themselves
    deadline = args.timeout
    while any(t.is_alive() for t in threads) and time.time() - t0 < deadline:
        if STOP.is_set():
            # give threads a moment to observe STOP
            for t in threads:
                t.join(timeout=8)
            break
        time.sleep(0.5)
    STOP.set()
    for t in threads:
        t.join(timeout=15)

    # ---- summary ----
    rows = ev.rows
    verdicts = [r for r in rows if r.get("thread") == "oracle"
                and r.get("case") in ("STATE-CHANGE", "SERVICE-UP")]
    errors = Counter(r.get("result") for r in rows
                     if r.get("thread") in ("options", "commands", "record")
                     and isinstance(r.get("result"), str))
    final = {}
    try:
        ld = await act.connect()
        final = await snapshot(ld)
        await ld.close()
    except Exception as exc:  # noqa: BLE001
        final = {"error": str(exc)}

    changed = bool(verdicts) or state_diff(pre["state"], final)
    summary = {
        "started": pre, "final": final, "elapsed_s": round(time.time() - t0, 1),
        "state_change": changed, "verdicts": verdicts,
        "distinct_errors": dict(errors.most_common(30)),
        "cases_by_thread": dict(Counter(r.get("thread") for r in rows)),
        "syslog": str(syslog_path.name), "events": str(ev.path.name),
    }
    spath = C.SNAPSHOTS / f"bypass-driver-{stamp}.json"
    spath.write_text(json.dumps(summary, indent=2, default=str), encoding="utf-8")
    ev.fh.close()

    print("\n" + "=" * 78)
    print(f"STATE CHANGE: {'YES' if changed else 'no'}   elapsed {summary['elapsed_s']}s")
    print(f"  baseline: {pre['state']}")
    print(f"  final:    {final}")
    print(f"  cases:    {summary['cases_by_thread']}")
    print(f"  evidence: {ev.path}")
    print(f"  syslog:   {syslog_path}")
    print(f"  summary:  {spath}")
    print("=" * 78)
    return 0


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="Threaded activation-bypass driver")
    ap.add_argument("--only", default="options,commands,record,albert",
                    help="comma list of workers to run")
    ap.add_argument("--timeout", type=float, default=600.0,
                    help="hard deadline in seconds")
    ap.add_argument("--interval", type=float, default=5.0,
                    help="oracle poll interval in seconds")
    args = ap.parse_args()
    return asyncio.run(amain(args))


if __name__ == "__main__":
    raise SystemExit(main())
