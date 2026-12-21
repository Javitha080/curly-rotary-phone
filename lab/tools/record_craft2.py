"""Crafted-record probe run #2 — identity-in-token + signature-gate matrix.

Run #1 (record_craft) died 5/5 at "Invalid IMEI/MEID." because identity sat
TOP-LEVEL in the record; the 12-08 ma-sig-key matrix proved group-2 reads the
AccountToken dict (identity inside token -> gate passed 10/10).

With IMEI cleared, every 12-08 case then died at "Failed to verify account
token signature." — including the nooptions case. gate10/gate11 decode:

  Options==nil  -> all flags 0 (cbz x21 -> 0x1003240e8)
  w19=UseFactoryCertificates  w20=UseQACertificates  w22=UseEnhancedValidation
  orr(w20,w19)==0 -> record["AccountTokenCertificate"] path (0x1003244b0)
  w22==0          -> SecCertificateCopyKey(ATC)  (0x100324948)
  lockcrypto_verify(key, AccountTokenSignature, AccountToken)  (0x100324a10)

So the nooptions case DID use our self-signed key and still failed => the
verify is not plain self-consistent PKCS1v15-SHA256, or the caller injects
factory defaults, or lockcrypto_verify trust-checks the cert.

Matrix (fresh session per case, stop on flip / NO ERROR):

  1 path-check   all-false options, NO AccountTokenCertificate
                 -> expect line 0xde "Failed to retrieve account token
                    certificate from activation record." (ATC path live);
                    sig-fail instead => caller still factory mode
  2 sha256       all-false + ATC + PKCS1v15-SHA256 over AccountToken bytes
  3 skipcert     + SkipCertificateValidation=True (FINDINGS 7.1: checked
                 against calling client — live test whether it still bites)
  4 sha1         PKCS1v15-SHA1 (legacy-algo hypothesis)
  5 xml-sha256   AccountToken = XML bytes, signed as given (12-08 shape
                 but with explicit all-false options)
  6 pss-sha256   RSA-PSS-SHA256
  7 noopts       no Options key at all (12-08 control reproduction)

Evidence: lab/snapshots/record-craft2-<stamp>.json
"""
from __future__ import annotations

import asyncio
import datetime as dt
import json
import os
import pathlib
import plistlib
import sys

LIB = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch"
    r"\ios-activation-protocol-notes-main\ios-activation-protocol-notes-main\scripts\lib"
)
sys.path.insert(0, str(LIB))

import activation as act  # noqa: E402
from cryptography import x509  # noqa: E402
from cryptography.hazmat.primitives import hashes, serialization  # noqa: E402
from cryptography.hazmat.primitives.asymmetric import padding  # noqa: E402
from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

UDID = os.environ.get("TARGET_UDID", "")
SERIAL = os.environ.get("TARGET_SERIAL", "")
IMEI1 = os.environ.get("TARGET_IMEI", "")
IMEI2 = os.environ.get("TARGET_IMEI2", "")
MEID = os.environ.get("TARGET_MEID", "")

SNAP = pathlib.Path(__file__).resolve().parents[1] / "snapshots"

OPTS_ALL_FALSE = {
    "SkipActivationRandomnessCheck": True,
    "UseFactoryCertificates": False,
    "UseQACertificates": False,
    "UseEnhancedValidation": False,
    "UseCommittedUIK": False,
    "SkipUCRTValidation": True,
}


def to_pem(der: bytes) -> bytes:
    return x509.load_der_x509_certificate(der).public_bytes(serialization.Encoding.PEM)


def sign_bytes(key, data: bytes, algo: str) -> bytes:
    if algo == "sha1":
        return key.sign(data, padding.PKCS1v15(), hashes.SHA1())
    if algo == "pss":
        return key.sign(
            data,
            padding.PSS(mgf=padding.MGF1(hashes.SHA256()), salt_length=32),
            hashes.SHA256(),
        )
    return key.sign(data, padding.PKCS1v15(), hashes.SHA256())


async def readback(ld) -> tuple[str, str, str]:
    await asyncio.sleep(1.2)
    state = str(await ld.get_value(key="ActivationState"))
    brick = str(await ld.get_value(key="BrickState"))
    ma = await act.command(ld, "GetActivationStateRequest")
    ma_state = str(ma.get("Value", ma))
    return state, brick, ma_state


async def run_case(ld, label: str, *, with_atc: bool, algo: str,
                   token_fmt: str, options, note: str) -> dict:
    out: dict = {"label": label, "note": note, "algo": algo,
                 "token_fmt": token_fmt, "with_atc": with_atc,
                 "options": "none" if options is None else sorted(options)}
    print(f"\n--- {label}  ({note})")
    session = await act.open_session(ld)
    if session is None:
        out["error"] = "session failed"
        print("    session failed")
        return out
    randomness = act.randomness_of(session)
    bb = session.inner.get("BasebandRequestInfo", {}) or {}

    def pick(name, fallback):
        v = bb.get(name) or fallback
        if isinstance(v, (bytes, bytearray)):
            v = v.decode("utf-8", "replace")
        return v or ""

    imei = pick("InternationalMobileEquipmentIdentity", IMEI1)
    imei2 = pick("InternationalMobileEquipmentIdentity2", IMEI2)
    meid = pick("MobileEquipmentIdentifier", MEID)
    serial = session.inner.get("DeviceID", {}).get("SerialNumber") or SERIAL

    # identity INSIDE the token — the run-#1 fix (12-08: 10/10 past group 2)
    token = {
        "SerialNumber": serial,
        "UniqueDeviceID": UDID,
        "ActivationRandomness": randomness,
        "InternationalMobileEquipmentIdentity": imei,
    }
    if imei2:
        token["InternationalMobileEquipmentIdentity2"] = imei2
    if meid:
        token["MobileEquipmentIdentifier"] = meid

    if token_fmt == "xml":
        token_bytes = plistlib.dumps(token, fmt=plistlib.FMT_XML)
    else:
        token_bytes = plistlib.dumps(token, fmt=plistlib.FMT_BINARY)
    xml_bytes = plistlib.dumps(token, fmt=plistlib.FMT_XML)

    key, cert_der = act.rsa_key_and_cert()
    signature = sign_bytes(key, token_bytes, algo)

    record = {
        "AccountToken": token_bytes,
        "AccountTokenXML": xml_bytes,
        "AccountTokenSignature": signature,
        "SerialNumber": serial,
        "UniqueDeviceID": UDID,
        "LDActivationVersion": 2,
        "ActivationRandomness": randomness,
        "InternationalMobileEquipmentIdentity": imei,
    }
    if imei2:
        record["InternationalMobileEquipmentIdentity2"] = imei2
    if meid:
        record["MobileEquipmentIdentifier"] = meid
    if with_atc:
        record["AccountTokenCertificate"] = to_pem(cert_der)

    payload: dict = {"Command": "HandleActivationInfoRequest", "Value": record}
    if options is not None:
        payload["Options"] = options

    result = await act.send(ld, payload)
    out["innermost"] = act.innermost(result)
    out["raw"] = repr(result)[:1500]
    print(f"    randomness={randomness} imei={imei}")
    print(f"    innermost: {out['innermost']}")
    print(f"    raw: {out['raw'][:400]}")

    state, brick, ma_state = await readback(ld)
    out["activation_state"] = state
    out["brick_state"] = brick
    out["ma_state"] = ma_state
    print(f"    readback: ActivationState={state} BrickState={brick} MA={ma_state}")
    return out


async def main() -> int:
    if not (UDID and SERIAL):
        print("set TARGET_UDID and TARGET_SERIAL")
        return 2
    stamp = dt.datetime.now().strftime("%Y%m%d-%H%M%S")
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    report: dict = {"generated": stamp, "udid_suffix": UDID[-8:]}
    try:
        report["start_state"] = {
            "ActivationState": await ld.get_value(key="ActivationState"),
            "BrickState": await ld.get_value(key="BrickState"),
            "ProductVersion": await ld.get_value(key="ProductVersion"),
        }
        print("start:", report["start_state"])

        cases = [
            dict(label="1 path-check no-ATC", with_atc=False, algo="sha256",
                 token_fmt="binary", options=dict(OPTS_ALL_FALSE),
                 note="expect line-0xde cert-retrieval error (ATC path live)"),
            dict(label="2 sha256 ATC all-false", with_atc=True, algo="sha256",
                 token_fmt="binary", options=dict(OPTS_ALL_FALSE),
                 note="primary: self-consistent SHA256, our key"),
            dict(label="3 skipcert-validation", with_atc=True, algo="sha256",
                 token_fmt="binary",
                 options={**OPTS_ALL_FALSE, "SkipCertificateValidation": True},
                 note="does the skip knob reach this verify?"),
            dict(label="4 sha1 ATC", with_atc=True, algo="sha1",
                 token_fmt="binary", options=dict(OPTS_ALL_FALSE),
                 note="legacy PKCS1v15-SHA1 hypothesis"),
            dict(label="5 xml-token sha256", with_atc=True, algo="sha256",
                 token_fmt="xml", options=dict(OPTS_ALL_FALSE),
                 note="AccountToken as XML bytes, signed as given"),
            dict(label="6 pss-sha256", with_atc=True, algo="pss",
                 token_fmt="binary", options=dict(OPTS_ALL_FALSE),
                 note="RSA-PSS-SHA256 hypothesis"),
            dict(label="7 noopts control", with_atc=True, algo="sha256",
                 token_fmt="binary", options=None,
                 note="12-08 reproduction with identity-in-token"),
        ]
        report["cases"] = []
        for case in cases:
            res = await run_case(ld, **case)
            report["cases"].append(res)
            if res.get("activation_state") in ("Activated", "FactoryActivated"):
                print(f"\n>>> STATE FLIP: {res['activation_state']}")
                break
            if res.get("innermost") == "NO ERROR":
                print("\n>>> NO ERROR but state unchanged — inspect raw")
                break

        report["end_state"] = {
            "ActivationState": await ld.get_value(key="ActivationState"),
            "BrickState": await ld.get_value(key="BrickState"),
        }
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    SNAP.mkdir(parents=True, exist_ok=True)
    path = SNAP / f"record-craft2-{stamp}.json"
    path.write_text(json.dumps(report, indent=2, default=str), encoding="utf-8")
    print(f"\nevidence: {path}")
    print("end:", report.get("end_state"))
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
