"""Force the production-certificate branch of _handle_activate.

The daemon's default options select factory validation, so every previous
submission was verified against Apple's 1024-bit factory root and the error was
wrapped as "Failed to validate activation record with factory certificates."
`_handle_activate` only skips that branch when the merged options contain
`UseFactoryCertificates` as an NSNumber with value false; the production branch
then overwrites factory/QA/enhanced with false and calls
`_verify_activation_record`, whose default cert path verifies the account-token
signature against our self-signed `AccountTokenCertificate` (RSA/SHA-1
PKCS#1 v1.5 over the exact `AccountToken` bytes).

This probe sends exactly that: a self-signed 2048-bit cert, a SHA-1 signature,
and explicit false flags. Syslog key sizes distinguish our key (2048) from the
factory root (1024).
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import re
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

OPTIONS = {
    "UseFactoryCertificates": False,
    "UseQACertificates": False,
    "UseEnhancedValidation": False,
    "UseEnhancedValidationWithVersionCheck": False,
}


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
    device = json.loads((C.ROOT / "lab" / "device-info.json").read_text(encoding="utf-8"))
    serial = device["SerialNumber"]
    ld = await act.connect()
    lines: list[dict] = []

    async def reader() -> None:
        try:
            async with SyslogService(ld) as svc:
                async for line in svc.watch():
                    text = str(line)
                    if "SecKeyVerifySignature" in text or "mobileactivationd" in text:
                        lines.append({"t": round(time.time(), 3), "line": text[:4000]})
        except Exception as exc:  # noqa: BLE001
            lines.append({"t": round(time.time(), 3), "line": f"<syslog {type(exc).__name__}: {exc}>"})

    task = asyncio.create_task(reader())
    await asyncio.sleep(1.5)

    session = await act.open_session(ld, post_activation=False)
    if session is None:
        task.cancel()
        print("session failed")
        return 1

    key, cert_der = act.rsa_key_and_cert(2048)
    cert_pem = pem(cert_der)
    numbers = key.public_key().public_numbers()
    modulus_hex = format(numbers.n, "x").upper()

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
        "AccountTokenCertificate": cert_pem,
        "AccountTokenSignature": signature,
        "SerialNumber": serial,
        "UniqueDeviceID": ld.udid,
        "LDActivationVersion": 2,
        "ActivationRandomness": act.randomness_of(session),
    }

    before = await ld.get_value(key="ActivationState")
    t0 = time.time()
    result = await act.send(ld, {"Command": "HandleActivationInfoRequest",
                                 "Value": record, "Options": OPTIONS})
    elapsed = round(time.time() - t0, 3)
    await asyncio.sleep(5.0)
    after = await ld.get_value(key="ActivationState")
    brick = await ld.get_value(key="BrickState")
    task.cancel()

    sizes = []
    for row in lines:
        m = re.search(r"SecKeyVerifySignature failed:.*?(\d+) bits", row["line"])
        if m:
            sizes.append(int(m.group(1)))
    mods = []
    for row in lines:
        m = re.search(r"modulus: ([0-9A-F]+)", row["line"])
        if m:
            mods.append(m.group(1))

    snap = {
        "started": C.now_iso(),
        "serial": serial,
        "token_keys": sorted(token),
        "token_sha1": __import__("hashlib").sha1(blob).hexdigest(),
        "cert_pem_sha256": __import__("hashlib").sha256(cert_pem).hexdigest(),
        "modulus_bits": numbers.n.bit_length(),
        "modulus_hex": modulus_hex,
        "options": OPTIONS,
        "before": before,
        "after": after,
        "brick": brick,
        "elapsed_s": elapsed,
        "error": act.innermost(result),
        "raw": str(result.get("Error", ""))[:4000],
        "sig_key_bits": sizes,
        "sig_moduli": mods,
        "syslog": lines,
    }
    out = C.SNAPSHOTS / f"ma-prod-{stamp}.json"
    out.write_text(json.dumps(snap, indent=2), encoding="utf-8")
    print(f"[*] state {before} -> {after}  brick={brick}  elapsed={elapsed}s")
    print(f"[*] innermost: {snap['error']}")
    print(f"[*] raw: {snap['raw'][:1500]}")
    print(f"[*] our modulus {numbers.n.bit_length()} bits, sig-key sizes seen: {sizes}")
    print(f"[*] modulus matches our key: {[m.upper() == modulus_hex for m in mods]}")
    print(f"[*] saved {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(amain()))
