"""Calibrate the live account-token verifier.

Every earlier record produced the same "Failed to verify account token
signature." regardless of whether a certificate, signature, or token was
present. This run establishes the field-to-error mapping first, then sweeps
the signed representation and hash. All cases use the non-factory branch:

    options[UseFactoryCertificates]=False, options[UseQACertificates]=False,
    options[UseEnhancedValidation]=False
    -> record[AccountTokenCertificate] -> _SecCertificateCopyKey
    -> _lockcrypto_verify(key, AccountTokenSignature, AccountToken)

Evidence: lab/snapshots/ma-calibrate-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import ssl
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from cryptography.hazmat.primitives import hashes  # noqa: E402
from cryptography.hazmat.primitives.asymmetric import padding  # noqa: E402

NOFACTORY = {
    "SkipActivationRandomnessCheck": True,
    "UseEnhancedValidation": False,
    "UseFactoryCertificates": False,
    "UseQACertificates": False,
}


def ident(inner: dict) -> dict:
    bb = inner.get("BasebandRequestInfo") or {}
    return {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                               "InternationalMobileEquipmentIdentity2",
                               "MobileEquipmentIdentifier") if bb.get(k)}


def pem(der: bytes) -> bytes:
    return ssl.DER_cert_to_PEM_cert(der).encode()


def token_obj(session, ld) -> dict:
    t = {"SerialNumber": session.inner.get("DeviceID", {}).get("SerialNumber"),
         "UniqueDeviceID": ld.udid,
         "ActivationRandomness": act.randomness_of(session)}
    t.update(ident(session.inner))
    return t


def sign(key, data: bytes, mode: str) -> bytes:
    if mode == "sha1":
        return key.sign(data, padding.PKCS1v15(), hashes.SHA1())
    if mode == "sha224":
        return key.sign(data, padding.PKCS1v15(), hashes.SHA224())
    if mode == "sha256":
        return key.sign(data, padding.PKCS1v15(), hashes.SHA256())
    if mode == "sha384":
        return key.sign(data, padding.PKCS1v15(), hashes.SHA384())
    if mode == "sha512":
        return key.sign(data, padding.PKCS1v15(), hashes.SHA512())
    if mode == "sha1digest":
        import hashlib
        d = hashlib.sha1(data).digest()
        return key.sign(d, padding.PKCS1v15(), hashes.SHA1())
    return b"\x00" * 256


CASES = [
    # label, token, signature, cert
    ("ctl-no-token", "none", "sha1", "pem"),
    ("ctl-no-sig", "xml", "none", "pem"),
    ("ctl-no-cert", "xml", "sha1", "none"),
    ("ctl-bad-cert", "xml", "sha1", "junk"),
    ("sig-sha1", "xml", "sha1", "pem"),
    ("sig-sha224", "xml", "sha224", "pem"),
    ("sig-sha256", "xml", "sha256", "pem"),
    ("sig-sha384", "xml", "sha384", "pem"),
    ("sig-sha512", "xml", "sha512", "pem"),
    ("sig-sha1digest", "xml", "sha1digest", "pem"),
    ("bin-token-sig-xml-sha1", "bin-xmlsig", "sha1", "pem"),
    ("bin-token-sig-bin-sha1", "bin-binsig", "sha1", "pem"),
]


async def amain() -> int:
    C.ensure_dirs()
    ld = await act.connect()
    snap: dict = {"started": C.now_iso(), "cases": []}
    try:
        warm = await act.open_session(ld, post_activation=False)
        if warm is None:
            print("warm failed")
            return 1
        for label, tok, sig, certkind in CASES:
            row: dict = {"label": label}
            session = await act.open_session(ld, post_activation=False)
            if session is None:
                row["skip"] = "session"
                snap["cases"].append(row)
                continue
            key, der = act.rsa_key_and_cert()
            t = token_obj(session, ld)
            xml = plistlib.dumps(t, fmt=plistlib.FMT_XML)
            binary = plistlib.dumps(t, fmt=plistlib.FMT_BINARY)
            record = {
                "SerialNumber": t["SerialNumber"],
                "UniqueDeviceID": ld.udid,
                "LDActivationVersion": 2,
                "ActivationRandomness": t["ActivationRandomness"],
            }
            if tok == "xml":
                record["AccountToken"] = xml
                signed = xml
            elif tok == "bin-binsig":
                record["AccountToken"] = binary
                record["AccountTokenXML"] = xml
                signed = binary
            elif tok == "bin-xmlsig":
                record["AccountToken"] = binary
                record["AccountTokenXML"] = xml
                signed = xml
            else:
                signed = xml
            if sig != "none":
                record["AccountTokenSignature"] = sign(key, signed, sig)
            if certkind == "pem":
                record["AccountTokenCertificate"] = pem(der)
            elif certkind == "junk":
                record["AccountTokenCertificate"] = b"junk-not-a-cert"
            payload = {"Command": "HandleActivationInfoRequest", "Value": record,
                       "Options": NOFACTORY}
            result = await act.send(ld, payload)
            raw = str(result.get("Error", ""))
            row["final"] = act.innermost(result)
            row["raw"] = raw[:2000]
            snap["cases"].append(row)
            print(f"  {label:<24} {row['final'][:100]}")
        snap["state_after"] = {k: await ld.get_value(key=k)
                               for k in ("ActivationState", "BrickState")}
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    out = C.SNAPSHOTS / f"ma-calibrate-{C.stamp()}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
