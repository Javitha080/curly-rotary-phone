"""Trace the first validation call of HandleActivationInfoRequest.

The factory retry in `_load_and_validate_activation_record` masks the first
call's error: every host-visible failure is wrapped as "Failed to validate
activation record with factory certificates." This probe submits a record that
should pass the default (non-factory) AccountToken path - identity fields in the
token, matching self-signed RSA AccountTokenCertificate, SHA-1 PKCS#1 v1.5
signature over the AccountToken bytes - while streaming mobileactivationd
syslog, to expose which rc the first call actually returns.

Evidence:
    lab/snapshots/ma-firstcall-<stamp>.json
    lab/logs/ma-firstcall-<stamp>.jsonl
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import ssl
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from cryptography.hazmat.primitives import hashes  # noqa: E402
from cryptography.hazmat.primitives.asymmetric import padding  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402


def ident(inner: dict) -> dict:
    bb = inner.get("BasebandRequestInfo") or {}
    return {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                               "InternationalMobileEquipmentIdentity2",
                               "MobileEquipmentIdentifier") if bb.get(k)}


def pem(der: bytes) -> bytes:
    return ssl.DER_cert_to_PEM_cert(der).encode()


async def amain() -> int:
    C.ensure_dirs()
    stamp = C.stamp()
    ld = await act.connect()
    lines: list[dict] = []
    stop = asyncio.Event()

    async def reader() -> None:
        try:
            async with SyslogService(ld) as svc:
                async for line in svc.watch():
                    text = str(line)
                    if "mobileactivationd" in text or "activation" in text.lower():
                        lines.append({"t": round(time.time(), 3), "line": text[:2400]})
                    if stop.is_set():
                        break
        except Exception as exc:  # noqa: BLE001
            lines.append({"t": round(time.time(), 3), "line": f"<syslog {type(exc).__name__}: {exc}>"})

    task = asyncio.create_task(reader())
    await asyncio.sleep(1.5)

    session = await act.open_session(ld, post_activation=False)
    if session is None:
        stop.set()
        await task
        print("session failed")
        return 1

    device = json.loads((C.ROOT / "lab" / "device-info.json").read_text(encoding="utf-8"))
    serial = device["SerialNumber"]
    key, cert = act.rsa_key_and_cert()
    token = {
        "SerialNumber": serial,
        "UniqueDeviceID": ld.udid,
        "ActivationRandomness": act.randomness_of(session),
    }
    token.update(ident(session.inner))
    blob = plistlib.dumps(token, fmt=plistlib.FMT_XML)
    signature = key.sign(blob, padding.PKCS1v15(), hashes.SHA1())

    record = {
        "AccountToken": blob,
        "AccountTokenXML": blob,
        "AccountTokenCertificate": pem(cert),
        "AccountTokenSignature": signature,
        "SerialNumber": token["SerialNumber"],
        "UniqueDeviceID": ld.udid,
        "LDActivationVersion": 2,
        "ActivationRandomness": act.randomness_of(session),
    }

    before = await ld.get_value(key="ActivationState")
    t0 = time.time()
    result = await act.send(ld, {"Command": "HandleActivationInfoRequest", "Value": record, "Options": {}})
    elapsed = round(time.time() - t0, 3)
    await asyncio.sleep(4.0)
    stop.set()
    try:
        await asyncio.wait_for(task, 5)
    except asyncio.TimeoutError:
        task.cancel()

    after = await ld.get_value(key="ActivationState")
    snap = {
        "started": C.now_iso(),
        "serial": token["SerialNumber"],
        "token_keys": sorted(token),
        "account_token_len": len(blob),
        "cert_pem_len": len(pem(cert)),
        "sig_len": len(signature),
        "before": before,
        "after": after,
        "elapsed_s": elapsed,
        "error": act.innermost(result),
        "raw": str(result.get("Error", ""))[:4000],
        "syslog": lines,
    }
    out = C.SNAPSHOTS / f"ma-firstcall-{stamp}.json"
    out.write_text(json.dumps(snap, indent=2), encoding="utf-8")
    log = C.LOGS / f"ma-firstcall-{stamp}.jsonl"
    with log.open("w", encoding="utf-8") as fh:
        for row in lines:
            fh.write(json.dumps(row, ensure_ascii=False) + "\n")

    print(f"[*] state {before} -> {after}  elapsed={elapsed}s")
    print(f"[*] innermost: {snap['error']}")
    print(f"[*] raw: {snap['raw'][:1200]}")
    print(f"[*] syslog lines: {len(lines)}")
    for row in lines[-40:]:
        print(row["line"][:200])
    print(f"[*] saved {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(amain()))
