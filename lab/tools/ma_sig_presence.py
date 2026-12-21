"""Decisive signature/certificate presence matrix, with nonce-race retries.

Cases keep a correct identity-bearing token and vary only the signature and
certificate material:
    valid sig / zero sig / no sig / no cert / cert+zero sig /
    binary AccountToken with sig over binary / binary token with sig over XML.

If the error is identical for valid and zero signatures, the daemon is not
checking our signature bytes - it is failing trust on the certificate before
(or while) verifying. Nonce/randomness races are retried on a fresh session.

Evidence: lab/snapshots/ma-sig-presence-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.asymmetric import padding


def ident(inner: dict) -> dict:
    bb = inner.get("BasebandRequestInfo", {}) or {}
    keep = ("InternationalMobileEquipmentIdentity", "InternationalMobileEquipmentIdentity2",
            "MobileEquipmentIdentifier")
    return {k: bb[k] for k in keep if bb.get(k)}


def build(session, ld, variant: str):
    key, cert = act.rsa_key_and_cert()
    extra = ident(session.inner)
    serial = session.inner.get("DeviceID", {}).get("SerialNumber")
    record = act.build_record(ld.udid, serial, act.randomness_of(session),
                              key=key, cert=cert, token_extra=extra)
    token = {"SerialNumber": serial, "UniqueDeviceID": ld.udid,
             "ActivationRandomness": act.randomness_of(session), **extra}
    if variant == "valid":
        pass
    elif variant == "zero-sig":
        record["AccountTokenSignature"] = b"\x00" * 256
    elif variant == "no-sig":
        record.pop("AccountTokenSignature", None)
    elif variant == "no-cert":
        record.pop("DeviceCertificate", None)
    elif variant == "uik-zero-sig":
        val = (session.inner.get("UIKCertification") or {}).get("UIKCertification")
        if val:
            record["DeviceCertificate"] = val
        record["AccountTokenSignature"] = b"\x00" * 256
    elif variant == "binary-sig-binary":
        bin_blob = plistlib.dumps(token, fmt=plistlib.FMT_BINARY)
        record["AccountToken"] = bin_blob
        record["AccountTokenXML"] = plistlib.dumps(token, fmt=plistlib.FMT_XML)
        record["AccountTokenSignature"] = key.sign(bin_blob, padding.PKCS1v15(), hashes.SHA256())
    elif variant == "binary-sig-xml":
        bin_blob = plistlib.dumps(token, fmt=plistlib.FMT_BINARY)
        xml_blob = plistlib.dumps(token, fmt=plistlib.FMT_XML)
        record["AccountToken"] = bin_blob
        record["AccountTokenXML"] = xml_blob
        record["AccountTokenSignature"] = key.sign(xml_blob, padding.PKCS1v15(), hashes.SHA256())
    elif variant == "xml-sig-binary":
        bin_blob = plistlib.dumps(token, fmt=plistlib.FMT_BINARY)
        xml_blob = plistlib.dumps(token, fmt=plistlib.FMT_XML)
        record["AccountToken"] = xml_blob
        record["AccountTokenXML"] = bin_blob
        record["AccountTokenSignature"] = key.sign(bin_blob, padding.PKCS1v15(), hashes.SHA256())
    return record


async def amain() -> int:
    C.ensure_dirs()
    ld = await act.connect()
    stamp = C.stamp()
    evidence: dict = {"started": C.now_iso(), "cases": []}
    variants = ["valid", "zero-sig", "no-sig", "no-cert", "uik-zero-sig",
                "binary-sig-binary", "binary-sig-xml", "xml-sig-binary"]
    try:
        for variant in variants:
            row: dict = {"variant": variant, "attempts": []}
            for attempt in range(1, 4):
                session = await act.open_session(ld, post_activation=False)
                if session is None:
                    row["attempts"].append({"attempt": attempt, "skip": "session"})
                    continue
                record = build(session, ld, variant)
                t0 = time.monotonic()
                result = await act.send(ld, {"Command": "HandleActivationInfoRequest", "Value": record})
                raw = str(result.get("Error", ""))
                err = act.innermost(result)
                row["attempts"].append({
                    "attempt": attempt, "ms": int((time.monotonic() - t0) * 1000),
                    "innermost": err, "race": ("Invalid activation nonce" in raw or "Invalid Randomness" in raw),
                    "raw": raw[:1200],
                })
                if "Invalid activation nonce" not in raw and "Invalid Randomness" not in raw:
                    break
            final = row["attempts"][-1] if row["attempts"] else {}
            row["final"] = final.get("innermost", "<none>")
            row["races"] = sum(1 for a in row["attempts"] if a.get("race"))
            evidence["cases"].append(row)
            print(f"  {variant:<18} final={row['final'][:56]:<56} attempts={len(row['attempts'])} races={row['races']}")
        evidence["state_after"] = {k: await ld.get_value(key=k) for k in ("ActivationState", "BrickState")}
        evidence["boot_after"] = await ld.get_value(key="BootSessionID")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    out = C.SNAPSHOTS / f"ma-sig-presence-{stamp}.json"
    out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
