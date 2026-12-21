"""st_handle.py — single-threaded HandleActivationInfoRequest probe.

Why: bypass_driver-20261208 ran 4 workers concurrently, each calling
open_session() against a daemon that tracks ONE current session — so every
record's ActivationRandomness was stomped before Handle processed it.
'Invalid Randomness (actual, expected)' may be self-inflicted.

This probe runs SEQUENTIAL rounds on one connection and captures the FULL
raw response (no innermost reduction):

  R1  BASE factory opts (UseFactoryCertificates=True, skip-randomness=True)
  R1b if Invalid Randomness: rebuild record with the daemon's *expected*
      value (fixed regex — the live message has NO parens) and resend
  R2  same session reused for a second Handle (session-staleness test)
  R3  BASE with UseFactoryCertificates=False (normal path)
  R4  factory opts with SkipActivationRandomnessCheck=False (does the
      option change the error? -> is it honored on this path?)
  R5  omit SkipActivationRandomnessCheck entirely

Non-destructive: Handle failure paths write no ark state; no Deactivate.
Evidence: lab/logs/st-handle-<stamp>.jsonl (full payloads + responses)
"""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import re
import sys
import traceback

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from cryptography.hazmat.primitives import hashes  # noqa: E402
from cryptography.hazmat.primitives.asymmetric import padding  # noqa: E402

PINNED = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
# live message has NO parens around actual (lib regex expects them — bug)
RAND_RE = re.compile(
    r"Invalid Randomness \(actual, expected\):\s*([0-9A-Fa-f\-]{36})\s*,\s*([0-9A-Fa-f\-]{36})"
)

BASE = {"SkipActivationRandomnessCheck": True, "UseEnhancedValidation": False,
        "UseFactoryCertificates": True}


def innermost(res: dict) -> str:
    return act.innermost(res)


def parse_rand(res: dict):
    m = RAND_RE.search(str(res.get("Error", "")))
    return (m.group(1), m.group(2)) if m else (None, None)


def make_record(session, ld, key, cert, randomness: str | None = None):
    """bypass_driver.make_record, with optional randomness override."""
    bb = session.inner.get("BasebandRequestInfo") or {}
    ident = {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                                "InternationalMobileEquipmentIdentity2",
                                "MobileEquipmentIdentifier") if bb.get(k)}
    serial = session.inner.get("DeviceID", {}).get("SerialNumber")
    rnd = randomness or act.randomness_of(session)
    token = {"SerialNumber": serial, "UniqueDeviceID": ld.udid,
             "ActivationRandomness": rnd, **ident}
    blob = act.plistlib.dumps(token)
    sig = key.sign(blob, padding.PKCS1v15(), hashes.SHA1())
    return {
        "AccountToken": blob,
        "AccountTokenXML": act.plistlib.dumps(token, fmt=act.plistlib.FMT_XML),
        "AccountTokenSignature": sig,
        "DeviceCertificate": cert,
        "AccountTokenCertificate": cert,
        "SerialNumber": serial,
        "UniqueDeviceID": ld.udid,
        "LDActivationVersion": 2,
        "ActivationRandomness": rnd,
    }


class Sink:
    def __init__(self, path):
        self.fh = path.open("w", encoding="utf-8")

    def write(self, round_, **kw):
        row = {"ts": C.now_iso(), "round": round_, **kw}
        self.fh.write(json.dumps(row, default=str, ensure_ascii=False) + "\n")
        self.fh.flush()
        res = str(kw.get("inner", ""))
        print(f"  [{round_:<6}] {res[:150]}", flush=True)


async def one_handle(ld, session, options, randomness=None):
    key, cert = act.rsa_key_and_cert()
    record = make_record(session, ld, key, cert, randomness=randomness)
    payload = {"Command": "HandleActivationInfoRequest", "Value": record,
               "Options": options}
    res = await act.send(ld, payload)
    return record, res


async def amain() -> int:
    C.ensure_dirs()
    stamp = C.stamp()
    sink = Sink(C.LOGS / f"st-handle-{stamp}.jsonl")

    ld = await act.connect()
    if getattr(ld, "udid", None) != PINNED:
        print(f"[!] connected to {ld.udid}, pinned is {PINNED} — aborting")
        await ld.close()
        return 2
    state = {k: await ld.get_value(key=k) for k in ("ActivationState", "BrickState")}
    print(f"[*] baseline {state}", flush=True)
    sink.write("baseline", state=state)

    # optional second channel: classic syslog relay, best-effort
    slog_task = None
    slog_path = C.LOGS / f"st-handle-syslog-{stamp}.jsonl"
    try:
        from pymobiledevice3.services.syslog_relay import SyslogService
        svc = SyslogService(ld)
        fh = slog_path.open("w", encoding="utf-8")

        async def pump():
            try:
                async for line in svc.watch():
                    text = str(line)
                    if any(w in text for w in ("mobileactivationd", "trustd",
                                               "MobileActivation", "MA:")):
                        fh.write(json.dumps({"t": str(getattr(line, "timestamp", "")),
                                             "m": text[:400]},
                                            ensure_ascii=False) + "\n")
                        fh.flush()
            except Exception as exc:  # noqa: BLE001
                fh.write(json.dumps({"m": f"<syslog ended: {type(exc).__name__}>"}))
                fh.close()

        slog_task = asyncio.create_task(pump())
        print("[*] syslog relay attached", flush=True)
    except Exception as exc:  # noqa: BLE001
        print(f"[!] syslog unavailable: {type(exc).__name__}: {exc}", flush=True)

    try:
        # ---------------- R1: fresh session, factory opts ----------------
        print("[*] R1 open_session + factory handle", flush=True)
        session = await act.open_session(ld, post_activation=False)
        if session is None:
            sink.write("R1", inner="session-failed")
            return 3
        record, res = await one_handle(ld, session, dict(BASE))
        actual, expected = parse_rand(res)
        sink.write("R1", inner=innermost(res), randomness_actual=actual,
                   randomness_expected=expected,
                   session_rnd=act.randomness_of(session),
                   error=str(res.get("Error", ""))[:3000])

        # ---------------- R1b: resend with daemon's expected randomness ----
        if expected:
            print("[*] R1b resend with daemon-expected randomness", flush=True)
            _, res2 = await one_handle(ld, session, dict(BASE),
                                       randomness=expected)
            sink.write("R1b", inner=innermost(res2),
                       randomness_actual=parse_rand(res2)[0],
                       randomness_expected=parse_rand(res2)[1],
                       error=str(res2.get("Error", ""))[:3000])

        # ---------------- R2: second Handle on same session ---------------
        print("[*] R2 same-session second handle", flush=True)
        _, res3 = await one_handle(ld, session, dict(BASE))
        sink.write("R2", inner=innermost(res3),
                   randomness_actual=parse_rand(res3)[0],
                   randomness_expected=parse_rand(res3)[1],
                   error=str(res3.get("Error", ""))[:3000])

        # ---------------- R3: fresh session, normal (non-factory) path ----
        print("[*] R3 fresh session, factory OFF", flush=True)
        session = await act.open_session(ld, post_activation=False)
        if session is None:
            sink.write("R3", inner="session-failed")
        else:
            opts3 = dict(BASE, UseFactoryCertificates=False)
            _, res4 = await one_handle(ld, session, opts3)
            sink.write("R3", inner=innermost(res4),
                       randomness_actual=parse_rand(res4)[0],
                       randomness_expected=parse_rand(res4)[1],
                       error=str(res4.get("Error", ""))[:3000])

            # ---------------- R4: factory on, skip-randomness OFF --------
            print("[*] R4 factory ON, skip-randomness OFF", flush=True)
            opts4 = dict(BASE, SkipActivationRandomnessCheck=False)
            _, res5 = await one_handle(ld, session, opts4)
            sink.write("R4", inner=innermost(res5),
                       randomness_actual=parse_rand(res5)[0],
                       randomness_expected=parse_rand(res5)[1],
                       error=str(res5.get("Error", ""))[:3000])

            # ---------------- R5: skip-randomness key omitted ------------
            print("[*] R5 skip-randomness omitted", flush=True)
            opts5 = {"UseEnhancedValidation": False, "UseFactoryCertificates": True}
            _, res6 = await one_handle(ld, session, opts5)
            sink.write("R5", inner=innermost(res6),
                       randomness_actual=parse_rand(res6)[0],
                       randomness_expected=parse_rand(res6)[1],
                       error=str(res6.get("Error", ""))[:3000])

        final = {k: await ld.get_value(key=k) for k in ("ActivationState", "BrickState")}
        print(f"[*] final {final}", flush=True)
        sink.write("final", state=final,
                   changed=final != state)
    except Exception:
        sink.write("CRASH", trace=traceback.format_exc()[-1500:])
        raise
    finally:
        if slog_task:
            slog_task.cancel()
            try:
                await slog_task
            except Exception:  # noqa: BLE001
                pass
        sink.fh.close()
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    print(f"[*] evidence: {sink.path if hasattr(sink, 'path') else C.LOGS / ('st-handle-' + stamp + '.jsonl')}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
