"""Crafted-record probe run #3 — V2 SESSION route (no forced factory).

Run #2 died 7/7 inside the legacy handler: `handleActivationInfo:` injects
UseFactoryCertificates=TRUE unconditionally (0x10032d014) -> factory branch ->
'Failed to verify account token signature.' — cryptographically unwinnable.

gate37-50 (24B156) proved the V2 dispatcher SPLITS at the parser:
  Command == HandleActivationInfoWithSessionRequest, Value = NSData plist
    - flat keys            -> legacy handler (dead end, run #2)
    - {"ActivationRecord"} -> _getSessionActivationRecordFromData fallback
      + message sibling "ActivationResponseHeaders" (NSDictionary)
        with nested "ARS" (NSString base64)
      -> decoded via -[NSData initWithBase64EncodedString:options:](s,1)
      -> session handler 0x10032f218 (NO UseFactoryCertificates injected ->
         handle_activate PRODUCTION branch @0x10032fd3ec).

Session handler gate chain (exact lines, gate38/49/50):
  0x5d1 'Invalid input.'                      code -2
  0x5d6 'Data Migration not complete.'        code -1
  0x5e0 'Device is already activated (%@).'   code -1   (Unactivated -> pass)
  0x5e5 'Invalid activation signature.'       code -1   (ARS nil/undecodable)
  validateActivationDataSignature(Value,ARS)
      fail -> 'Failed to verify message signature (%@): %d' code -15
              (worker: _mbdz5ztWyQD(DRM-session, data, sig))
  0x5eb 'Failed to extract activation record.' code -2
  0x5f1 'Invalid activation nonce.'           code -1   (activationNonce nil)
  0x5f8 'Invalid activation session (actual, expected): (%@, %@)' code -1
         (activationSessionClientName must equal current client name)
  -> builds {ActivationRecord: record} + options {ActivationRandomness: nonce,
     UseCommittedUIK: bool} -> _handle_activate 0x1002fce30 production.

Prerequisites established by act.open_session():
  CreateTunnel1SessionInfoRequest  -> DRM session generated +
                                      setActivationSessionClientName:
  POST albert .../drmHandshake     -> Apple response body
  CreateTunnel1ActivationInfoRequest(handshake) -> handleSessionResponse:
                                      -> session valid (+nonce)

Matrix (fresh session per case, stop on flip / NO ERROR):
  1 no-session-ars   no open_session, ARS=garbage   -> does validate run on
                     auto-created (un-handshaken) session? -15 vs 0x5f1
  2 no-ars           open_session, ARS omitted      -> expect 0x5e5 plumbing
  3 ars-garbage      open_session, 256B random b64  -> expect -15 + status
  4 ars-empty        open_session, b64("")          -> zero-length sig status
  5 ars-oursig       open_session, RSA-PKCS1v15-SHA256
                     over the exact Value plist bytes with our key

Evidence: lab/snapshots/record-craft3-<stamp>.json
Syslog:   python lab/tools/syslog_capture.py --duration 300 --process mobileactivationd
"""
from __future__ import annotations

import asyncio
import base64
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
MEID = os.environ.get("TARGET_MEIF", "")

SNAP = pathlib.Path(__file__).resolve().parents[1] / "snapshots"


def to_pem(der: bytes) -> bytes:
    return x509.load_der_x509_certificate(der).public_bytes(serialization.Encoding.PEM)


async def readback(ld) -> tuple[str, str, str]:
    await asyncio.sleep(1.2)
    state = str(await ld.get_value(key="ActivationState"))
    brick = str(await ld.get_value(key="BrickState"))
    ma = await act.command(ld, "GetActivationStateRequest")
    ma_state = str(ma.get("Value", ma))
    return state, brick, ma_state


async def run_case(ld, label: str, *, use_session: bool, ars_mode: str,
                   note: str) -> dict:
    out: dict = {"label": label, "note": note, "ars_mode": ars_mode,
                 "use_session": use_session}
    print(f"\n--- {label}  ({note})")

    randomness = None
    if use_session:
        sess = await act.open_session(ld, post_activation=False)
        if sess is None:
            out["error"] = "open_session failed"
            print("    open_session failed")
            return out
        randomness = act.randomness_of(sess)
        bb = sess.inner.get("BasebandRequestInfo", {}) or {}

        def pick(name, fallback):
            v = bb.get(name) or fallback
            if isinstance(v, (bytes, bytearray)):
                v = v.decode("utf-8", "replace")
            return v or ""

        imei = pick("InternationalMobileEquipmentIdentity", IMEI1)
        imei2 = pick("InternationalMobileEquipmentIdentity2", IMEI2)
        meid = pick("MobileEquipmentIdentifier", MEID)
        serial = sess.inner.get("DeviceID", {}).get("SerialNumber") or SERIAL
    else:
        imei, imei2, meid, serial = IMEI1, IMEI2, MEID, SERIAL

    token = {
        "SerialNumber": serial,
        "UniqueDeviceID": UDID,
        "ActivationRandomness": randomness or "00000000-0000-0000-0000-000000000000",
        "InternationalMobileEquipmentIdentity": imei,
    }
    if imei2:
        token["InternationalMobileEquipmentIdentity2"] = imei2
    if meid:
        token["MobileEquipmentIdentifier"] = meid

    token_bytes = plistlib.dumps(token, fmt=plistlib.FMT_BINARY)
    xml_bytes = plistlib.dumps(token, fmt=plistlib.FMT_XML)

    key, cert_der = act.rsa_key_and_cert()
    signature = key.sign(token_bytes, padding.PKCS1v15(), hashes.SHA256())

    record = {
        "AccountToken": token_bytes,
        "AccountTokenXML": xml_bytes,
        "AccountTokenSignature": signature,
        "AccountTokenCertificate": to_pem(cert_der),
        "DeviceCertificate": to_pem(cert_der),
        "SerialNumber": serial,
        "UniqueDeviceID": UDID,
        "LDActivationVersion": 2,
        "ActivationRandomness": token["ActivationRandomness"],
        "InternationalMobileEquipmentIdentity": imei,
    }
    if imei2:
        record["InternationalMobileEquipmentIdentity2"] = imei2
    if meid:
        record["MobileEquipmentIdentifier"] = meid

    # session-shaped: must FAIL _getActivationRecordFromData (no flat
    # AccountToken/DeviceCertificate at top level) to reach the fallback.
    value_bytes = plistlib.dumps({"ActivationRecord": record},
                                 fmt=plistlib.FMT_BINARY)

    payload: dict = {
        "Command": "HandleActivationInfoWithSessionRequest",
        "Value": value_bytes,
    }
    if ars_mode == "garbage":
        payload["ActivationResponseHeaders"] = {
            "ARS": base64.b64encode(os.urandom(256)).decode()}
    elif ars_mode == "empty":
        payload["ActivationResponseHeaders"] = {"ARS": ""}
    elif ars_mode == "oursig":
        sig = key.sign(value_bytes, padding.PKCS1v15(), hashes.SHA256())
        payload["ActivationResponseHeaders"] = {
            "ARS": base64.b64encode(sig).decode()}
    # ars_mode == "none" -> no ActivationResponseHeaders key at all

    out["value_len"] = len(value_bytes)
    result = await act.send(ld, payload)
    out["innermost"] = act.innermost(result)
    out["raw"] = repr(result)[:1500]
    print(f"    randomness={randomness} imei={imei} value_len={len(value_bytes)}")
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
            dict(label="1 no-session-ars-garbage", use_session=False,
                 ars_mode="garbage",
                 note="auto-created DRM session, no handshake: -15 or 0x5f1?"),
            dict(label="2 session no-ars", use_session=True, ars_mode="none",
                 note="plumbing: expect 'Invalid activation signature.' 0x5e5"),
            dict(label="3 session ars-garbage", use_session=True,
                 ars_mode="garbage",
                 note="primary: expect -15 verify status from _mbdz5ztWyQD"),
            dict(label="4 session ars-empty", use_session=True, ars_mode="empty",
                 note="zero-length signature behavior"),
            dict(label="5 session ars-oursig", use_session=True,
                 ars_mode="oursig",
                 note="PKCS1v15-SHA256 over Value bytes, our key"),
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
    path = SNAP / f"record-craft3-{stamp}.json"
    path.write_text(json.dumps(report, indent=2, default=str), encoding="utf-8")
    print(f"\nevidence: {path}")
    print("end:", report.get("end_state"))
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
