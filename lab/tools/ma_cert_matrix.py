"""Certificate-independence matrix for the account token signature check.

Question: does the verifier use any key supplied by the record? Cases vary the
two certificate fields (AccountTokenCertificate, DeviceCertificate) between
absent, empty, garbage, a valid self-signed cert, and the device's own UIK
blob, while the token signature is always a real RSA/SHA-256 signature over the
exact AccountToken bytes made with the self-signed key.

If garbage certificates still produce "Failed to verify account token
signature.", the signature check runs before, and independently of, both
fields - the verifying key is fixed in the daemon/OS.

Evidence: lab/snapshots/ma-cert-matrix-<stamp>.json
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

from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.asymmetric import padding


def build(session, ld, key, cert, token_cert, device_cert):
    bb = session.inner.get("BasebandRequestInfo") or {}
    ident = {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                                "InternationalMobileEquipmentIdentity2",
                                "MobileEquipmentIdentifier") if bb.get(k)}
    serial = session.inner.get("DeviceID", {}).get("SerialNumber")
    token = {"SerialNumber": serial, "UniqueDeviceID": ld.udid,
             "ActivationRandomness": act.randomness_of(session), **ident}
    token_bytes = plistlib.dumps(token, fmt=plistlib.FMT_BINARY)
    record = {
        "AccountToken": token_bytes,
        "AccountTokenXML": plistlib.dumps(token, fmt=plistlib.FMT_XML),
        "AccountTokenSignature": key.sign(token_bytes, padding.PKCS1v15(), hashes.SHA256()),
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


async def amain() -> int:
    C.ensure_dirs()
    ld = await act.connect()
    snap: dict = {"started": C.now_iso(), "cases": []}
    try:
        warm = await act.open_session(ld, post_activation=False)
        if warm is None:
            print("warm session failed")
            return 1
        sniff = await act.open_session(ld, post_activation=False)
        if sniff is None:
            print("session failed")
            return 1
        uik = (sniff.inner.get("UIKCertification") or {}).get("UIKCertification", b"")

        cases = [
            ("baseline certs", "cert", "cert"),
            ("garbage both", b"not a certificate", b"not a certificate"),
            ("empty both", b"", b""),
            ("empty token cert", b"", "cert"),
            ("empty device cert", "cert", b""),
            ("uik both", uik, uik),
            ("uik token only", uik, "cert"),
            ("uik device only", "cert", uik),
            ("token-cert-matches-sig", "cert", "cert"),
        ]
        for label, token_cert, device_cert in cases:
            row: dict = {"label": label}
            for attempt in (1, 2):
                session = await act.open_session(ld, post_activation=False)
                if session is None:
                    row["skip"] = "session"
                    continue
                key, cert = act.rsa_key_and_cert()
                tc = cert if token_cert == "cert" else token_cert
                dc = cert if device_cert == "cert" else device_cert
                record = build(session, ld, key, cert, tc, dc)
                result = await act.send(ld, {"Command": "HandleActivationInfoRequest", "Value": record})
                raw = str(result.get("Error", ""))
                row["attempts"] = row.get("attempts", []) + [{
                    "n": attempt, "innermost": act.innermost(result),
                    "race": ("Invalid Randomness" in raw or "Invalid activation nonce" in raw),
                    "raw": raw[:1200],
                }]
                if not row["attempts"][-1]["race"]:
                    break
            final = row["attempts"][-1]
            row["final"] = final["innermost"]
            snap["cases"].append(row)
            print(f"  {label:<26} {row['final'][:70]}")
        snap["state_after"] = {k: await ld.get_value(key=k) for k in ("ActivationState", "BrickState")}
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    path = C.SNAPSHOTS / f"ma-cert-matrix-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
