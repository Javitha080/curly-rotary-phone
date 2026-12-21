"""Which key and which bytes verify AccountTokenSignature?

The reference notes reach "Invalid IMEI/MEID." with a self-signed RSA cert and
an XML token whose AccountToken and AccountTokenXML bytes are identical. Their
IMEI variant 7 (identity present) then hits "Failed to verify account token
signature." - the same error we localized as a fixed key. But none of our
earlier matrices tested the exact combination: XML token == AccountTokenXML,
signature over those exact bytes, identity present, cert fields supplied,
Options present.

This matrix isolates the two questions:
  key:   does supplying DeviceCertificate / AccountTokenCertificate change the
         outcome vs garbage/absent certs?
  bytes: does signing the XML bytes vs the binary plist change the outcome?

One fresh session per case; nonce races retried. No state changes.

Evidence: lab/snapshots/ma-sig-key-<stamp>.json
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
    return {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                               "InternationalMobileEquipmentIdentity2",
                               "MobileEquipmentIdentifier") if bb.get(k)}


def build(session, ld, key, cert, *, imei: bool, token_fmt: str, sig_target: str,
          token_cert, device_cert, sig_mode: str):
    serial = session.inner.get("DeviceID", {}).get("SerialNumber")
    token = {"SerialNumber": serial, "UniqueDeviceID": ld.udid,
             "ActivationRandomness": act.randomness_of(session)}
    if imei:
        token.update(ident(session.inner))
    if token_fmt == "xml":
        token_bytes = plistlib.dumps(token, fmt=plistlib.FMT_XML)
        xml_bytes = token_bytes
    else:
        token_bytes = plistlib.dumps(token, fmt=plistlib.FMT_BINARY)
        xml_bytes = plistlib.dumps(token, fmt=plistlib.FMT_XML)
    if sig_target == "xml":
        signed = xml_bytes
    elif sig_target == "binary":
        signed = token_bytes if token_fmt == "binary" else plistlib.dumps(token, fmt=plistlib.FMT_BINARY)
    else:  # xml-this: sign the AccountToken bytes as given
        signed = token_bytes
    if sig_mode == "valid":
        signature = key.sign(signed, padding.PKCS1v15(), hashes.SHA256())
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
    if token_cert is not None:
        record["AccountTokenCertificate"] = token_cert
    if device_cert is not None:
        record["DeviceCertificate"] = device_cert
    return record


CASES = [
    # label, imei, token_fmt, sig_target, token_cert, device_cert, options, sig_mode
    ("ref-noimei-xml-options", False, "xml", "xml", "cert", "cert", True, "valid"),
    ("imei-xml-sigxml-certs-both", True, "xml", "xml", "cert", "cert", True, "valid"),
    ("imei-xml-sigxml-device-only", True, "xml", "xml", None, "cert", True, "valid"),
    ("imei-xml-sigxml-tokencert-only", True, "xml", "xml", "cert", None, True, "valid"),
    ("imei-xml-sigxml-no-certs", True, "xml", "xml", None, None, True, "valid"),
    ("imei-xml-sigxml-garbage", True, "xml", "xml", "junk", "junk", True, "valid"),
    ("imei-xml-sigbinary-certs-both", True, "xml", "binary", "cert", "cert", True, "valid"),
    ("imei-bin-sigbinary-certs-both", True, "binary", "binary", "cert", "cert", True, "valid"),
    ("imei-xml-sigxml-certs-nooptions", True, "xml", "xml", "cert", "cert", False, "valid"),
    ("imei-xml-zero-sig-certs", True, "xml", "xml", "cert", "cert", True, "zero"),
    ("imei-xml-sigxml-uik", True, "xml", "xml", "uik", "uik", True, "valid"),
    ("ref-noimei-xml-nooptions", False, "xml", "xml", "cert", "cert", False, "valid"),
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
        for (label, imei, tfmt, starget, tcert, dcert, options,
             sig_mode) in CASES:
            row: dict = {"label": label}
            for attempt in (1, 2, 3):
                session = await act.open_session(ld, post_activation=False)
                if session is None:
                    row["skip"] = "session"
                    continue
                key, cert = act.rsa_key_and_cert()
                uik = (session.inner.get("UIKCertification") or {}).get("UIKCertification", b"")

                def pick(kind):
                    if kind == "cert":
                        return cert
                    if kind == "uik":
                        return uik
                    if kind == "junk":
                        return b"not a certificate"
                    return None

                record = build(session, ld, key, cert, imei=imei, token_fmt=tfmt,
                               sig_target=starget, token_cert=pick(tcert),
                               device_cert=pick(dcert), sig_mode=sig_mode)
                payload: dict = {"Command": "HandleActivationInfoRequest", "Value": record}
                if options:
                    payload["Options"] = OPTIONS
                result = await act.send(ld, payload)
                raw = str(result.get("Error", ""))
                row.setdefault("attempts", []).append({
                    "n": attempt, "innermost": act.innermost(result),
                    "race": ("Invalid Randomness" in raw or "Invalid activation nonce" in raw),
                    "raw": raw[:1600],
                })
                if not row["attempts"][-1]["race"]:
                    break
            row["final"] = row["attempts"][-1]["innermost"] if row.get("attempts") else "<none>"
            snap["cases"].append(row)
            print(f"  {label:<34} {row['final'][:74]}")
        snap["state_after"] = {k: await ld.get_value(key=k) for k in ("ActivationState", "BrickState")}
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    out = C.SNAPSHOTS / f"ma-sig-key-{C.stamp()}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
