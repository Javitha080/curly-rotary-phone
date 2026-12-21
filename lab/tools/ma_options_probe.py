"""The Options gate: does HandleActivationInfoRequest read a top-level Options dict?

The protocol notes claim Options{SkipActivationRandomnessCheck,
UseEnhancedValidation, UseFactoryCertificates} is accepted and that
UseEnhancedValidation=False switches certificate handling to the
SecCertificateCopyKey path. Our pipeline has never sent it.

Each case: identity-bearing token, signature over the exact token bytes with
the self-signed certificate's key, both certificate fields carrying that
certificate. If any Options combination changes the error, the verifier branch
is real and gets a dedicated follow-up.

Evidence: lab/snapshots/ma-options-<stamp>.json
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


def make_record(session, ld, key, cert, token_as_dict=False):
    bb = session.inner.get("BasebandRequestInfo") or {}
    ident = {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                                "InternationalMobileEquipmentIdentity2",
                                "MobileEquipmentIdentifier") if bb.get(k)}
    serial = session.inner.get("DeviceID", {}).get("SerialNumber")
    token = {"SerialNumber": serial, "UniqueDeviceID": ld.udid,
             "ActivationRandomness": act.randomness_of(session), **ident}
    bin_blob = plistlib.dumps(token, fmt=plistlib.FMT_BINARY)
    record = {
        "AccountToken": token if token_as_dict else bin_blob,
        "AccountTokenXML": plistlib.dumps(token, fmt=plistlib.FMT_XML),
        "AccountTokenSignature": key.sign(bin_blob, padding.PKCS1v15(), hashes.SHA256()),
        "DeviceCertificate": cert,
        "AccountTokenCertificate": cert,
        "SerialNumber": serial,
        "UniqueDeviceID": ld.udid,
        "LDActivationVersion": 2,
        "ActivationRandomness": act.randomness_of(session),
    }
    return record


CASES = [
    ("no options", None, False),
    ("notes options", dict(act.OPTIONS_SKIP), False),
    ("enhanced=false only", {"UseEnhancedValidation": False}, False),
    ("skip=true only", {"SkipActivationRandomnessCheck": True}, False),
    ("factory=false only", {"UseFactoryCertificates": False}, False),
    ("empty options", {}, False),
    ("options enhanced=false+factory=false",
     {"UseEnhancedValidation": False, "UseFactoryCertificates": False}, False),
    ("options skip+enhanced=false", {"SkipActivationRandomnessCheck": True,
                                     "UseEnhancedValidation": False}, False),
    ("options in value", "IN_VALUE", False),
    ("options + token dict", dict(act.OPTIONS_SKIP), True),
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
        for label, options, token_as_dict in CASES:
            row: dict = {"label": label, "options": options if options != "IN_VALUE" else "in-value"}
            for attempt in (1, 2, 3):
                session = await act.open_session(ld, post_activation=False)
                if session is None:
                    row["skip"] = "session"
                    continue
                key, cert = act.rsa_key_and_cert()
                record = make_record(session, ld, key, cert, token_as_dict)
                payload: dict = {"Command": "HandleActivationInfoRequest", "Value": record}
                if options == "IN_VALUE":
                    record["Options"] = dict(act.OPTIONS_SKIP)
                elif options is not None:
                    payload["Options"] = options
                result = await act.send(ld, payload)
                raw = str(result.get("Error", ""))
                innermost = act.innermost(result)
                row.setdefault("attempts", []).append({
                    "n": attempt, "innermost": innermost,
                    "race": ("Invalid Randomness" in raw or "Invalid activation nonce" in raw),
                    "raw": raw[:1600],
                })
                if not row["attempts"][-1]["race"]:
                    break
            row["final"] = row["attempts"][-1]["innermost"]
            snap["cases"].append(row)
            print(f"  {label:<40} {row['final'][:70]}")
        snap["state_after"] = {k: await ld.get_value(key=k) for k in ("ActivationState", "BrickState")}
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    path = C.SNAPSHOTS / f"ma-options-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
