"""rec_live2.py - map which create-path writes the daemon activationNonce
ivar that handleActivationInfo requires (gate @0x10032d030-0x10032d044,
error 'Invalid activation nonce.' @0x10032d320, single-use consume at
0x10032d050).

rec_live1 result: open_session (tunnel1 flow) -> Handle = 'Invalid activation
nonce.' for every case. Test which sequence makes the gate pass.

Cases (fresh lockdown connection each, single-threaded, syslog captured):
  L1  legacy CreateActivationInfoRequest(FactoryActivation=true) -> Handle
      (record randomness = the fresh ActivationRandomness from the XML)
  T1  open_session(post_activation=False) -> Handle  (repro of rec_live1)
  S1  CreateTunnel1SessionInfoRequest only -> Handle (dummy randomness)
  D1  Handle immediately, no create at all (control: expect nonce error)

Record = identity-bearing dict (serial/udid/randomness) signed with a fresh
RSA key; signature content is irrelevant here - we only need to pass the
nonce gate to see the NEXT error.

Evidence: lab/snapshots/rec-live2-<stamp>.json + lab/logs/rec-live2-<stamp>.log
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from cryptography.hazmat.primitives import hashes, serialization  # noqa: E402
from cryptography.hazmat.primitives.asymmetric import padding, rsa  # noqa: E402

BASE = {"SkipActivationRandomnessCheck": True, "UseEnhancedValidation": False,
        "UseFactoryCertificates": True}


def make_key():
    return rsa.generate_private_key(public_exponent=65537, key_size=2048)


def cert_for(key) -> bytes:
    from cryptography import x509
    from cryptography.x509.oid import NameOID
    import datetime
    name = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, "probe")])
    cert = (x509.CertificateBuilder()
            .subject_name(name).issuer_name(name)
            .public_key(key.public_key())
            .serial_number(x509.random_serial_number())
            .not_valid_before(datetime.datetime.now(datetime.timezone.utc)
                              - datetime.timedelta(days=1))
            .not_valid_after(datetime.datetime.now(datetime.timezone.utc)
                             + datetime.timedelta(days=3650))
            .sign(key, hashes.SHA256()))
    return cert.public_bytes(serialization.Encoding.PEM)


async def build_record(ld, key, randomness: str) -> dict:
    serial = await ld.get_value(key="SerialNumber")
    token = {"SerialNumber": serial, "UniqueDeviceID": ld.udid,
             "ActivationRandomness": randomness}
    blob = plistlib.dumps(token)
    sig = key.sign(blob, padding.PKCS1v15(), hashes.SHA1())
    return {
        "AccountToken": blob,
        "AccountTokenXML": plistlib.dumps(token, fmt=plistlib.FMT_XML),
        "AccountTokenSignature": sig,
        "DeviceCertificate": cert_for(key),
        "AccountTokenCertificate": cert_for(key),
        "SerialNumber": serial,
        "UniqueDeviceID": ld.udid,
        "LDActivationVersion": 2,
        "ActivationRandomness": randomness,
    }


def chain(res) -> list[str]:
    import re
    flat = str(res.get("Error", res))
    hits = re.findall(r'\\"([^\\"]{3,140})\\"', flat)
    out = []
    for h in hits:
        if "UserInfo" in h or h.startswith("Error Domain") or h.startswith("NS"):
            continue
        if h not in out:
            out.append(h)
    return out[:6]


async def syslog_session():
    """Background syslog capture; returns (task, buf)."""
    buf = {"raw": b"", "stop": False}

    async def cap(ld0):
        try:
            conn = await ld0.start_lockdown_service("com.apple.syslog_relay")
        except Exception as e:  # noqa: BLE001
            print(f"  syslog start failed: {type(e).__name__}: {e}")
            return
        try:
            while not buf["stop"]:
                try:
                    data = await asyncio.wait_for(conn.recv_any(4096), timeout=1.0)
                except asyncio.TimeoutError:
                    continue
                if not data:
                    break
                buf["raw"] += data
        finally:
            try:
                await conn.close()
            except Exception:  # noqa: BLE001
                pass

    ld0 = await act.connect()
    task = asyncio.create_task(cap(ld0))
    await asyncio.sleep(1.0)
    return task, buf, ld0


def parse_syslog(raw: bytes) -> list[str]:
    msgs, off = [], 0
    while off + 4 <= len(raw):
        ln = struct.unpack(">I", raw[off:off + 4])[0]
        if ln == 0 or ln > (1 << 20) or off + 4 + ln > len(raw):
            return [p.decode("utf-8", "replace").strip()
                    for p in raw.split(b"\x00") if p.strip()]
        msgs.append(raw[off + 4:off + 4 + ln].rstrip(b"\x00").decode("utf-8", "replace"))
        off += 4 + ln
    return msgs


async def amain() -> int:
    C.ensure_dirs()
    snap: dict = {"started": C.now_iso(), "cases": []}
    log_lines: list[str] = []

    def log(s: str) -> None:
        log_lines.append(s)
        print(s, flush=True)

    key = make_key()
    cap_task, buf, cap_ld = await syslog_session()

    try:
        # ---- L1: legacy create then Handle ----
        ld = await act.connect()
        try:
            res = await act.send(ld, {"Command": "CreateActivationInfoRequest",
                                      "Options": {"FactoryActivation": True}})
            inner = act.innermost(res)
            randomness = None
            xml = (res.get("Value") or {}).get("ActivationInfoXML") if isinstance(res.get("Value"), dict) else None
            if xml:
                p = plistlib.loads(xml)
                randomness = p.get("ActivationRandomness")
            log(f"L1 create: {inner}  randomness={randomness}")
            if randomness:
                rec = await build_record(ld, key, randomness)
                res2 = await act.send(ld, {"Command": "HandleActivationInfoRequest",
                                           "Value": rec, "Options": dict(BASE)})
                log(f"L1 handle: {act.innermost(res2)}  chain={chain(res2)}")
                snap["cases"].append({"label": "L1", "create": inner,
                                      "handle": act.innermost(res2),
                                      "chain": chain(res2)})
            else:
                snap["cases"].append({"label": "L1", "create": inner,
                                      "handle": "skipped-no-randomness"})
        finally:
            try:
                await ld.close()
            except Exception:  # noqa: BLE001
                pass

        # ---- T1: tunnel1 session then Handle (rec_live1 repro) ----
        ld = await act.connect()
        try:
            session = await act.open_session(ld, post_activation=False)
            if session is None:
                log("T1: session failed")
                snap["cases"].append({"label": "T1", "error": "session-failed"})
            else:
                rec = await build_record(ld, key, act.randomness_of(session))
                res = await act.send(ld, {"Command": "HandleActivationInfoRequest",
                                          "Value": rec, "Options": dict(BASE)})
                log(f"T1 handle: {act.innermost(res)}  chain={chain(res)}")
                snap["cases"].append({"label": "T1", "handle": act.innermost(res),
                                      "chain": chain(res)})
        finally:
            try:
                await ld.close()
            except Exception:  # noqa: BLE001
                pass

        # ---- S1: session-info only then Handle (dummy randomness) ----
        ld = await act.connect()
        try:
            res = await act.command(ld, "CreateTunnel1SessionInfoRequest")
            inner = act.innermost(res)
            rec = await build_record(ld, key, "00000000-0000-0000-0000-000000000000")
            res2 = await act.send(ld, {"Command": "HandleActivationInfoRequest",
                                       "Value": rec, "Options": dict(BASE)})
            log(f"S1 sessioninfo={inner}  handle={act.innermost(res2)}  chain={chain(res2)}")
            snap["cases"].append({"label": "S1", "sessioninfo": inner,
                                  "handle": act.innermost(res2),
                                  "chain": chain(res2)})
        finally:
            try:
                await ld.close()
            except Exception:  # noqa: BLE001
                pass

        # ---- D1: Handle with no create at all (control) ----
        ld = await act.connect()
        try:
            rec = await build_record(ld, key, "11111111-1111-1111-1111-111111111111")
            res = await act.send(ld, {"Command": "HandleActivationInfoRequest",
                                      "Value": rec, "Options": dict(BASE)})
            log(f"D1 handle: {act.innermost(res)}  chain={chain(res)}")
            snap["cases"].append({"label": "D1", "handle": act.innermost(res),
                                  "chain": chain(res)})
        finally:
            try:
                await ld.close()
            except Exception:  # noqa: BLE001
                pass
    finally:
        await asyncio.sleep(1.5)
        buf["stop"] = True
        try:
            await asyncio.wait_for(cap_task, timeout=5)
        except Exception:  # noqa: BLE001
            cap_task.cancel()
        try:
            await cap_ld.close()
        except Exception:  # noqa: BLE001
            pass

    lines = parse_syslog(buf["raw"])
    kw = ("nonce", "activation (legacy)", "activation message", "requested by",
          "handleactivationinfo", "session client", "invalid activation")
    matches = [l for l in lines if any(k in l.lower() for k in kw)]
    snap["syslog_total"] = len(lines)
    snap["syslog_matches"] = matches[-80:]
    log(f"\nsyslog: {len(lines)} lines, {len(matches)} matches")
    for l in matches[-40:]:
        log("  " + l[:260])

    (C.LOGS / f"rec-live2-{C.stamp()}.log").write_text(
        "\n".join(log_lines), encoding="utf-8")
    path = C.SNAPSHOTS / f"rec-live2-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
