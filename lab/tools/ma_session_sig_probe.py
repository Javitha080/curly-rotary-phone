"""Calibrate the session activation-signature gate.

HandleActivationInfoWithSessionRequest has two paths:
  Value parses as a full record      -> handleActivationInfo: (factory options)
  Value parses as {ActivationRecord} -> handleActivationInfoWithSession:
                                        + ActivationResponseHeaders.ARS

The second path is the only XPC route to the non-factory verifier. It first
runs -[MobileActivationDaemon validateActivationDataSignature:...] which
requires a live DRM session and verifies ARS over the raw Value bytes.

This probe maps the gate: no session vs live session, missing ARS, empty ARS,
zeros, random, and our RSA signatures over the Value blob.

Evidence: lab/snapshots/ma-session-sig-<stamp>.json
"""
from __future__ import annotations

import asyncio
import base64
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


def b64(data: bytes) -> str:
    return base64.b64encode(data).decode()


def record_blob(record: dict) -> bytes:
    return plistlib.dumps({"ActivationRecord": record}, fmt=plistlib.FMT_XML)


async def amain() -> int:
    C.ensure_dirs()
    ld = await act.connect()
    snap: dict = {"started": C.now_iso(), "cases": []}
    session = None
    try:
        # 1) no session at all
        blob = record_blob({})
        r = await act.send(ld, {"Command": "HandleActivationInfoWithSessionRequest",
                                "Value": blob,
                                "ActivationResponseHeaders": {"ARS": b64(b"")}})
        snap["cases"].append({"label": "no-session-empty-ars", "innermost": act.innermost(r),
                              "raw": str(r.get("Error", ""))[:1200]})
        print(f"  {'no-session-empty-ars':<26} {act.innermost(r)[:90]}")

        # 2) open one live session, then run the matrix against it
        session = await act.open_session(ld, post_activation=False)
        if session is None:
            print("session open failed")
            return 1
        random_sig = bytes(range(256))
        cases = [
            ("no-headers", None),
            ("ars-missing", {"ActivationResponseHeaders": {}}),
            ("ars-empty", {"ActivationResponseHeaders": {"ARS": b64(b"")}}),
            ("ars-b64junk", {"ActivationResponseHeaders": {"ARS": "!!!!notbase64!!!!"}}),
            ("ars-zeros256", {"ActivationResponseHeaders": {"ARS": b64(b"\x00" * 256)}}),
            ("ars-rand256", {"ActivationResponseHeaders": {"ARS": b64(random_sig)}}),
        ]
        # our RSA signatures over the raw Value blob
        key, der = act.rsa_key_and_cert()
        for label, alg in (("ars-rsa-sha1", hashes.SHA1()),
                           ("ars-rsa-sha256", hashes.SHA256())):
            sig = key.sign(blob, padding.PKCS1v15(), alg)
            cases.append((label, {"ActivationResponseHeaders": {"ARS": b64(sig)}}))
        # RSA signature over the parsed record bytes (alternative interpretation)
        inner = plistlib.dumps({}, fmt=plistlib.FMT_XML)
        sig_inner = key.sign(inner, padding.PKCS1v15(), hashes.SHA256())
        cases.append(("ars-rsa-inner-sha256", {"ActivationResponseHeaders": {"ARS": b64(sig_inner)}}))

        for label, extra in cases:
            payload = {"Command": "HandleActivationInfoWithSessionRequest", "Value": blob}
            if extra:
                payload.update(extra)
            r = await act.send(ld, payload)
            row = {"label": label, "innermost": act.innermost(r),
                   "raw": str(r.get("Error", ""))[:1600]}
            snap["cases"].append(row)
            print(f"  {label:<26} {row['innermost'][:90]}")

        # 3) factory control: plain record (first extractor succeeds)
        bb = session.inner.get("BasebandRequestInfo") or {}
        ident = {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                                    "InternationalMobileEquipmentIdentity2",
                                    "MobileEquipmentIdentifier") if bb.get(k)}
        serial = session.inner.get("DeviceID", {}).get("SerialNumber")
        key, cert = act.rsa_key_and_cert()
        plain = act.build_record(ld.udid, serial, act.randomness_of(session),
                                 key=key, cert=cert, token_extra=ident)
        r = await act.send(ld, {"Command": "HandleActivationInfoWithSessionRequest",
                                "Value": plistlib.dumps(plain)})
        snap["cases"].append({"label": "factory-control", "innermost": act.innermost(r),
                              "raw": str(r.get("Error", ""))[:1600]})
        print(f"  {'factory-control':<26} {act.innermost(r)[:90]}")

        snap["state_after"] = {k: await ld.get_value(key=k)
                               for k in ("ActivationState", "BrickState")}
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    out = C.SNAPSHOTS / f"ma-session-sig-{C.stamp()}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
