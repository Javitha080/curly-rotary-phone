"""SHA-1 signature probe for AccountTokenSignature.

Static result from `_lockcrypto_digest_data` + `_lockcrypto_verify`:
  digest = SHA1(AccountToken bytes)          (20 bytes, CCDigest alg 8)
  alg    = kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA1
  call   = SecKeyVerifySignature(key, alg, digest, signature, &err)

Every earlier case signed SHA-256, so every IMEI-bearing token died at
"Failed to verify account token signature." This matrix swaps in SHA-1 and
keeps the same record shape. Negative controls (SHA-256, zero sig, no cert)
stay in the run so a pass cannot be explained by the device not checking.

Evidence: lab/snapshots/ma-sha1-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from cryptography.hazmat.primitives import hashes  # noqa: E402
from cryptography.hazmat.primitives.asymmetric import padding  # noqa: E402

OPTIONS = dict(act.OPTIONS_SKIP)


def ident(inner: dict) -> dict:
    bb = inner.get("BasebandRequestInfo") or {}
    out = {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                              "InternationalMobileEquipmentIdentity2",
                              "MobileEquipmentIdentifier") if bb.get(k)}
    return out


def build(session, ld, key, cert, *, token_fmt="xml", sig_hash="sha1",
          token_cert="cert", device_cert="cert", options=True):
    serial = session.inner.get("DeviceID", {}).get("SerialNumber")
    token = {"SerialNumber": serial, "UniqueDeviceID": ld.udid,
             "ActivationRandomness": act.randomness_of(session)}
    token.update(ident(session.inner))
    if token_fmt == "xml":
        token_bytes = plistlib.dumps(token, fmt=plistlib.FMT_XML)
        xml_bytes = token_bytes
    else:
        token_bytes = plistlib.dumps(token, fmt=plistlib.FMT_BINARY)
        xml_bytes = plistlib.dumps(token, fmt=plistlib.FMT_XML)
    if sig_hash == "sha1":
        signature = key.sign(token_bytes, padding.PKCS1v15(), hashes.SHA1())
    elif sig_hash == "sha256":
        signature = key.sign(token_bytes, padding.PKCS1v15(), hashes.SHA256())
    else:
        signature = b"\x00" * 256
    record = {
        "AccountToken": token_bytes,
        "AccountTokenXML": xml_bytes,
        "AccountTokenSignature": signature,
        "SerialNumber": serial,
        "UniqueDeviceID": ld.udid,
        "LDActivationVersion": 2,
        "ActivationRandomness": act.randomness_of(session),
    }
    if token_cert == "cert":
        record["AccountTokenCertificate"] = cert
    if device_cert == "cert":
        record["DeviceCertificate"] = cert
    return record, token


CASES = [
    # label, token_fmt, sig_hash, token_cert, device_cert, options
    ("imei-xml-sha1-certs-both", "xml", "sha1", "cert", "cert", True),
    ("imei-xml-sha1-device-only", "xml", "sha1", None, "cert", True),
    ("imei-xml-sha1-tokencert-only", "xml", "sha1", "cert", None, True),
    ("imei-xml-sha1-no-certs", "xml", "sha1", None, None, True),
    ("imei-xml-sha1-zero-sig", "xml", "zero", "cert", "cert", True),
    ("imei-xml-sha256-certs-both", "xml", "sha256", "cert", "cert", True),
    ("imei-bin-sha1-certs-both", "binary", "sha1", "cert", "cert", True),
    ("imei-xml-sha1-nooptions", "xml", "sha1", "cert", "cert", False),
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
        for label, tfmt, sig, tcert, dcert, options in CASES:
            row: dict = {"label": label}
            for attempt in (1, 2, 3):
                session = await act.open_session(ld, post_activation=False)
                if session is None:
                    row["skip"] = "session"
                    continue
                key, cert = act.rsa_key_and_cert()
                record, token = build(session, ld, key, cert, token_fmt=tfmt,
                                      sig_hash=sig, token_cert=tcert,
                                      device_cert=dcert, options=options)
                row["token_keys"] = sorted(token)
                row["token_len"] = len(record["AccountToken"])
                payload: dict = {"Command": "HandleActivationInfoRequest", "Value": record}
                if options:
                    payload["Options"] = OPTIONS
                result = await act.send(ld, payload)
                raw = str(result.get("Error", ""))
                row.setdefault("attempts", []).append({
                    "n": attempt, "innermost": act.innermost(result),
                    "race": ("Invalid Randomness" in raw or "Invalid activation nonce" in raw),
                    "raw": raw[:2000],
                })
                if not row["attempts"][-1]["race"]:
                    break
            row["final"] = row["attempts"][-1]["innermost"] if row.get("attempts") else "<none>"
            snap["cases"].append(row)
            print(f"  {label:<30} {row['final'][:90]}")
        snap["state_after"] = {k: await ld.get_value(key=k)
                               for k in ("ActivationState", "BrickState")}
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    out = C.SNAPSHOTS / f"ma-sha1-{C.stamp()}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
