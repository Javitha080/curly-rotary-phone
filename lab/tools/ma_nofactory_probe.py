"""Non-factory certificate path probe.

Static control flow in `_verify_activation_record_certificates`:

  options[UseFactoryCertificates] | options[UseQACertificates] != 0
      -> _copyRootCertificate -> _lockcrypto_extract_public -> Apple root key
  else
      -> record[AccountTokenCertificate] -> _lockcrypto_cert_from_pem_data
      -> UseEnhancedValidation == 0 ? _SecCertificateCopyKey(that cert)
      -> _lockcrypto_verify(key, AccountTokenSignature, AccountToken)

The reference OPTIONS_SKIP sets UseFactoryCertificates=True, which selects the
built-in root and makes every record-supplied cert irrelevant. This run flips
both factory flags off and supplies the certificate as PEM (the parser is
`_lockcrypto_cert_from_pem_data`), with SHA-1 because `_lockcrypto_verify`
uses kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA1 over a 20-byte CCDigest.

Evidence: lab/snapshots/ma-nofactory-<stamp>.json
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

FACTORY = dict(act.OPTIONS_SKIP)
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


def build(session, ld, key, der_cert, *, token_fmt="xml", sig_hash="sha1",
          cert_form="pem", token_cert=True):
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
    if token_cert:
        record["AccountTokenCertificate"] = pem(der_cert) if cert_form == "pem" else der_cert
    return record, token


CASES = [
    # label, token_fmt, sig_hash, cert_form, token_cert, options
    ("nofactory-pem-sha1", "xml", "sha1", "pem", True, NOFACTORY),
    ("nofactory-pem-sha1-repeat", "xml", "sha1", "pem", True, NOFACTORY),
    ("nofactory-pem-sha256", "xml", "sha256", "pem", True, NOFACTORY),
    ("nofactory-pem-zero-sig", "xml", "zero", "pem", True, NOFACTORY),
    ("nofactory-der-sha1", "xml", "sha1", "der", True, NOFACTORY),
    ("nofactory-no-cert", "xml", "sha1", "pem", False, NOFACTORY),
    ("nofactory-bin-sha1", "binary", "sha1", "pem", True, NOFACTORY),
    ("factory-pem-sha1", "xml", "sha1", "pem", True, FACTORY),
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
        for label, tfmt, sig, form, tcert, options in CASES:
            row: dict = {"label": label}
            for attempt in (1, 2, 3):
                session = await act.open_session(ld, post_activation=False)
                if session is None:
                    row["skip"] = "session"
                    continue
                key, cert = act.rsa_key_and_cert()
                record, token = build(session, ld, key, cert, token_fmt=tfmt,
                                      sig_hash=sig, cert_form=form,
                                      token_cert=tcert)
                row["token_keys"] = sorted(token)
                row["cert_pem"] = record.get("AccountTokenCertificate", b"")[:27].decode("latin-1", "replace")
                payload: dict = {"Command": "HandleActivationInfoRequest", "Value": record,
                                 "Options": options}
                result = await act.send(ld, payload)
                raw = str(result.get("Error", ""))
                row.setdefault("attempts", []).append({
                    "n": attempt, "innermost": act.innermost(result),
                    "race": ("Invalid Randomness" in raw or "Invalid activation nonce" in raw),
                    "raw": raw[:2200],
                })
                if not row["attempts"][-1]["race"]:
                    break
            row["final"] = row["attempts"][-1]["innermost"] if row.get("attempts") else "<none>"
            snap["cases"].append(row)
            print(f"  {label:<28} {row['final'][:100]}")
        snap["state_after"] = {k: await ld.get_value(key=k)
                               for k in ("ActivationState", "BrickState")}
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    out = C.SNAPSHOTS / f"ma-nofactory-{C.stamp()}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
