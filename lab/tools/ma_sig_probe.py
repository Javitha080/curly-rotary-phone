"""Signature-check probe: where the account-token signature is verified and with what.

Each case opens a fresh tunnel-1 session, builds a record whose AccountToken
carries the device's real IMEI/IMEI2/MEID (+EID where noted), and varies one
input to the signature/certificate check:

    - raw error chain (full nesting)
    - EID added to the token
    - AccountTokenCertificate present
    - DeviceCertificate = device-supplied UIKCertification / FairPlayCertChain /
      RKCertification
    - AccountToken binary vs XML, signature over either
    - signature algorithm SHA-256 / SHA-1 / PSS
    - full stage-3 info echoed into the record

Evidence: lab/snapshots/ma-sig-probe-<stamp>.json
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
    out = {}
    for k in ("InternationalMobileEquipmentIdentity", "InternationalMobileEquipmentIdentity2",
              "MobileEquipmentIdentifier"):
        if bb.get(k):
            out[k] = bb[k]
    # EID from the device's own activation-info if present, else caller-supplied.
    for k in ("EID", "ElectronicSerialNumber", "IntegratedCircuitCardIdentity"):
        if bb.get(k):
            out[k] = bb[k]
    return out


def describe(value):
    if isinstance(value, (bytes, bytearray)):
        return {"bytes": len(value), "head": bytes(value[:24]).hex()}
    if isinstance(value, dict):
        return {k: describe(v) for k, v in value.items()}
    if isinstance(value, list):
        return [describe(v) for v in value]
    return value


async def main() -> int:
    C.ensure_dirs()
    ld = await act.connect()
    stamp = C.stamp()
    evidence: dict = {"started": C.now_iso(), "cases": []}
    try:
        # Shape of the device-supplied certificate material (one session).
        probe = await act.open_session(ld, post_activation=False)
        if probe is None:
            print("session failed")
            return 1
        ui = probe.inner.get("UIKCertification")
        evidence["uik_shape"] = describe(ui)
        evidence["device_cert_request_shape"] = describe(probe.inner.get("DeviceCertRequest"))
        print("UIKCertification:", json.dumps(describe(ui), indent=1)[:900])
        print("DeviceCertRequest:", json.dumps(describe(probe.inner.get("DeviceCertRequest")), indent=1)[:300])

        # One session is consumed for the probe; remaining cases each fresh.
        cases = [
            ("A token:identity3 (raw)", "identity3", None),
            ("B token:identity3+EID", "identity4", None),
            ("C token:identity3+EID+token-cert", "identity4", "token_cert"),
            ("D devcert:UIKCertification", "identity3", "uik"),
            ("E devcert:FairPlayCertChain", "identity3", "fairplay"),
            ("F devcert:RKCertification", "identity3", "rk"),
            ("G binary token, sig over binary", "identity3", "binary_sig"),
            ("H binary token, sig over XML", "identity3", "binary_sig_xml"),
            ("I sig SHA-1", "identity3", "sha1"),
            ("J sig PSS", "identity3", "pss"),
            ("K identity3+stage3 echo", "identity3", "echo"),
            ("L identity3+EID+stage3 echo", "identity4", "echo"),
        ]

        for label, id_mode, variant in cases:
            session = await act.open_session(ld, post_activation=False)
            if session is None:
                evidence["cases"].append({"label": label, "skip": "session"})
                print(f"  {label:<34} SKIP session")
                continue
            uid = ident(session.inner)
            if id_mode == "identity3":
                extra = {k: uid[k] for k in ("InternationalMobileEquipmentIdentity",
                                             "InternationalMobileEquipmentIdentity2",
                                             "MobileEquipmentIdentifier") if k in uid}
            else:
                extra = {k: uid[k] for k in ("InternationalMobileEquipmentIdentity",
                                             "InternationalMobileEquipmentIdentity2",
                                             "MobileEquipmentIdentifier",
                                             "EID") if k in uid}
                if "EID" not in extra:
                    extra["EID"] = "89049032006008882600063958049275"
            key, cert = act.rsa_key_and_cert()
            xml_bytes = plistlib.dumps(extra)
            token = {"SerialNumber": session.inner.get("DeviceID", {}).get("SerialNumber"),
                     "UniqueDeviceID": ld.udid, "ActivationRandomness": act.randomness_of(session), **extra}
            xml_blob = plistlib.dumps(token, fmt=plistlib.FMT_XML)
            bin_blob = plistlib.dumps(token, fmt=plistlib.FMT_BINARY)

            record = act.build_record(ld.udid, session.inner.get("DeviceID", {}).get("SerialNumber"),
                                      act.randomness_of(session), key=key, cert=cert,
                                      token_extra=extra)
            if variant == "token_cert":
                record["AccountTokenCertificate"] = cert
            elif variant == "uik":
                val = (session.inner.get("UIKCertification") or {}).get("UIKCertification")
                if val:
                    record["DeviceCertificate"] = val
            elif variant == "fairplay":
                record["DeviceCertificate"] = session.info.get("FairPlayCertChain", b"")
            elif variant in ("rk",):
                record["DeviceCertificate"] = session.info.get("RKCertification", b"")
            elif variant in ("binary_sig", "binary_sig_xml"):
                record["AccountToken"] = bin_blob
                record["AccountTokenXML"] = xml_blob
                signed = bin_blob if variant == "binary_sig" else xml_blob
                record["AccountTokenSignature"] = key.sign(signed, padding.PKCS1v15(), hashes.SHA256())
            elif variant == "sha1":
                record["AccountTokenSignature"] = key.sign(xml_blob, padding.PKCS1v15(), hashes.SHA1())
            elif variant == "pss":
                record["AccountTokenSignature"] = key.sign(xml_blob, padding.PSS(
                    mgf=padding.MGF1(hashes.SHA256()), salt_length=padding.PSS.DIGEST_LENGTH), hashes.SHA256())
            elif variant == "echo":
                for k, v in session.info.items():
                    if k != "ActivationInfoXML":
                        record[k] = v
                record["ActivationInfoXML"] = session.info.get("ActivationInfoXML")
            t0 = time.monotonic()
            result = await act.send(ld, {"Command": "HandleActivationInfoRequest", "Value": record})
            row = {
                "label": label, "ms": int((time.monotonic() - t0) * 1000),
                "innermost": act.innermost(result),
                "raw": str(result.get("Error", ""))[:4000],
            }
            evidence["cases"].append(row)
            print(f"  {label:<34} {row['ms']:>5}ms  {row['innermost'][:60]}")
        evidence["state_after"] = {k: await ld.get_value(key=k) for k in ("ActivationState", "BrickState")}
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    out = C.SNAPSHOTS / f"ma-sig-probe-{stamp}.json"
    out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    # Print the first raw chain compactly for the console record.
    if evidence["cases"]:
        print("---- raw chain (case A) ----")
        print(evidence["cases"][0]["raw"][:1500])
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
