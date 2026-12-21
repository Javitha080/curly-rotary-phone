"""Crafted-record probe run #5 -- PER-KEY handshake swap matrix + symmetric forgery.

Static (validateActivationDataSignature @ 0x100329f34 -> block_invoke @
0x10032a164): the verify key is read from the daemon's session object by the
OLLVM trampoline _mbdz5ztWyQD(session, data, dataLen, sig, sigLen).
Run #3: key material exists ONLY after handshake ingest (no handshake ->
-42901), so the key is one of the 4 ingested keys:
  serverKP (85 B)  -- run #4 substitution did not change the outcome
  HandshakeResponseMessage (508 B, starts 02)
  SUInfo (121 B)   -- run #4 synthetic copy failed parsing (-42916)
  FDRBlob (32 B)   -- exactly HMAC/AES key size -> PRIMARY CANDIDATE

Run #4's echo comparison (serverKP_echo_is_ours=false) could not distinguish
"swap neutralized" from "swap landed but verify ignores serverKP"; this run
records full echo provenance (fed KP vs echoed KP vs control) to settle it.

Matrix (fresh session + fresh drmHandshake POST per case, captured fallback):
  1 control+ecder      real handshake, ECDSA(record)          -> anchor -42928
  2 swapKP+ecder       serverKP=OURS                          -> echo provenance
  3 swapHRM+ecder      HandshakeResponseMessage=508B rand     -> status transition?
  4 swapSUInfo+ecder   SUInfo=121B rand                       -> -42916 parse? transition?
  5 swapFDR+ecder      FDRBlob=32B rand, ECDSA                -> control for 6/7
  6 swapFDR+hmac256    FDRBlob=OURS, ARS=HMAC-SHA256(ourFDR, record)  -> THE forgery
  7 swapFDR+hmac1      FDRBlob=OURS, ARS=HMAC-SHA1 variant

Oracles: echo provenance (ours / fed-original / derived), info_error,
innermost status (ANY deviation from -42928 = transition), two-channel
readback after every case.  Stop on state flip or "NO ERROR".

Evidence: lab/snapshots/record-craft5-<stamp>.json
"""
from __future__ import annotations

import asyncio
import base64
import datetime as dt
import hashlib
import hmac
import json
import os
import pathlib
import plistlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import record_craft4 as base  # noqa: E402  (LIB path, key material, helpers)
import requests  # noqa: E402
from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

import activation as act  # noqa: E402

LAB = HERE.parent
SNAP = LAB / "snapshots"

# known 32 B value substituted for FDRBlob -> lets us COMPUTE the ARS if the
# daemon verifies an HMAC under the ingested FDRBlob
OUR_FDR = os.urandom(32)

SWAP_KEY = {
    "swapKP": "serverKP",
    "swapHRM": "HandshakeResponseMessage",
    "swapSUInfo": "SUInfo",
    "swapFDR": "FDRBlob",
}


def _hex(v) -> str | None:
    return v.hex() if isinstance(v, (bytes, bytearray)) else None


def forge(real: dict, mode: str) -> tuple[bytes, dict]:
    d = dict(real)
    key = SWAP_KEY[mode]
    if mode == "swapKP":
        d[key] = base.OUR_SERVER_KP
    elif mode == "swapHRM":
        d[key] = b"\x02" + os.urandom(507)
    elif mode == "swapSUInfo":
        d[key] = os.urandom(121)
    elif mode == "swapFDR":
        d[key] = OUR_FDR
    out = plistlib.dumps(d, fmt=plistlib.FMT_XML)
    back = plistlib.loads(out)
    return out, {
        "forge_ok": back.get(key) == d[key],
        "swapped_key": key,
        "forged_kp_hex": _hex(back.get("serverKP")),
        "forged_fdr_hex": _hex(back.get("FDRBlob")),
    }


async def get_hs(sess_value: dict, fallback: bytes) -> tuple[bytes, str]:
    try:
        r = requests.post(
            act.DRM_URL,
            data=plistlib.dumps(sess_value),
            headers={"Content-Type": "application/x-apple-plist",
                     "Accept": "application/xml", "User-Agent": act.USER_AGENT,
                     "Expect": "100-continue"},
            timeout=30,
        )
        if r.status_code == 200 and r.content:
            return r.content, "fresh"
        note = f"fallback(http {r.status_code})"
    except Exception as e:  # noqa: BLE001
        note = f"fallback({type(e).__name__}: {e})"
    return fallback, note


async def run_case(ld, *, label: str, hs_mode: str, ars_mode: str, note: str,
                   fallback: bytes) -> dict:
    out: dict = {"label": label, "note": note, "hs_mode": hs_mode,
                 "ars_mode": ars_mode}
    print(f"\n--- {label}  ({note})")

    sess = await base.get_session_info(ld)
    if sess is None:
        out["error"] = "session info refused"
        return out
    out["sess_keys"] = sorted(sess)

    hs_bytes, hs_src = await get_hs(sess, fallback)
    out["hs_source"] = hs_src

    if hs_mode == "real":
        fed = hs_bytes
        fed_real = plistlib.loads(hs_bytes)
    else:
        fed_real = plistlib.loads(hs_bytes)
        fed, chk = forge(fed_real, hs_mode)
        out.update(chk)
    out["orig_kp_hex"] = _hex(fed_real.get("serverKP"))
    out["fed_kp_hex"] = _hex(plistlib.loads(fed).get("serverKP"))
    print(f"  hs={hs_src} forge_ok={out.get('forge_ok', 'n/a')}")

    info = await act.command(ld, "CreateTunnel1ActivationInfoRequest", fed)
    out["info_error"] = act.innermost(info) if "Error" in info else None
    value_out = info.get("Value") if isinstance(info.get("Value"), dict) else {}
    out["echo_keys"] = sorted(value_out) if value_out else []
    echo_kp = value_out.get("serverKP")
    out["echo_kp_hex"] = _hex(echo_kp)
    if echo_kp is not None:
        out["echo_matches_fed"] = echo_kp == plistlib.loads(fed).get("serverKP")
        out["echo_matches_orig"] = echo_kp == fed_real.get("serverKP")
    print(f"  info_err={out['info_error']} echo=fed:{out.get('echo_matches_fed')} "
          f"orig:{out.get('echo_matches_orig')} echo_kp={str(out.get('echo_kp_hex'))[:32]}...")
    if "Error" in info:
        out["innermost"] = f"INFO-FAIL: {out['info_error']}"
        state, brick, ma = await base.readback(ld)
        out.update(activation_state=state, brick_state=brick, ma_state=ma)
        print(f"    readback: AS={state} BS={brick} MA={ma}")
        return out

    randomness = None
    try:
        inner = plistlib.loads(value_out["ActivationInfoXML"])
        randomness = inner["ActivationRequestInfo"]["ActivationRandomness"]
        bb = inner.get("BasebandRequestInfo", {}) or {}
    except Exception:  # noqa: BLE001
        inner, bb = {}, {}

    def pick(name, fallback_v):
        v = bb.get(name) or fallback_v
        if isinstance(v, (bytes, bytearray)):
            v = v.decode("utf-8", "replace")
        return v or ""

    imei = pick("InternationalMobileEquipmentIdentity", base.IMEI1)
    imei2 = pick("InternationalMobileEquipmentIdentity2", base.IMEI2)
    meid = pick("MobileEquipmentIdentifier", base.MEID)
    serial = (inner.get("DeviceID", {}) or {}).get("SerialNumber") or base.SERIAL

    value_bytes = base.make_record(randomness, imei, imei2, meid, serial)
    payload: dict = {"Command": "HandleActivationInfoWithSessionRequest",
                     "Value": value_bytes}

    if ars_mode == "ecder":
        ars = base64.b64encode(base.sign_ecdsa(value_bytes, raw=False)).decode()
    elif ars_mode == "hmac256":
        ars = base64.b64encode(
            hmac.new(OUR_FDR, value_bytes, hashlib.sha256).digest()).decode()
    elif ars_mode == "hmac1":
        ars = base64.b64encode(
            hmac.new(OUR_FDR, value_bytes, hashlib.sha1).digest()).decode()
    else:
        ars = None
    if ars is not None:
        payload["ActivationResponseHeaders"] = {"ARS": ars}

    out["value_len"] = len(value_bytes)
    result = await act.send(ld, payload)
    out["innermost"] = act.innermost(result)
    out["raw"] = repr(result)[:1500]
    print(f"    innermost: {out['innermost']}")
    print(f"    raw: {out['raw'][:300]}")

    state, brick, ma_state = await base.readback(ld)
    out.update(activation_state=state, brick_state=brick, ma_state=ma_state)
    print(f"    readback: AS={state} BS={brick} MA={ma_state}")
    return out


async def main() -> int:
    stamp = dt.datetime.now().strftime("%Y%m%d-%H%M%S")
    ld = await create_using_usbmux(serial=base.UDID, connection_type="USB")
    fallback = base.newest_handshake()
    report: dict = {
        "generated": stamp,
        "udid_suffix": base.UDID[-8:],
        "real_handshake_fallback": base.newest_handshake_path().name,
        "our_serverKP_hex": base.OUR_SERVER_KP.hex(),
        "our_fdr_hex": OUR_FDR.hex(),
        "start_state": {},
    }
    try:
        report["start_state"] = {
            "ActivationState": await ld.get_value(key="ActivationState"),
            "BrickState": await ld.get_value(key="BrickState"),
        }
        print("start:", report["start_state"])

        cases = [
            dict(label="1 control+ecder", hs_mode="real", ars_mode="ecder",
                 note="anchor: expect -42928"),
            dict(label="2 swapKP+ecder", hs_mode="swapKP", ars_mode="ecder",
                 note="echo provenance: ours / fed-original / derived?"),
            dict(label="3 swapHRM+ecder", hs_mode="swapHRM", ars_mode="ecder",
                 note="HRM 508B rand: status transition?"),
            dict(label="4 swapSUInfo+ecder", hs_mode="swapSUInfo", ars_mode="ecder",
                 note="expect -42916 parse fail or transition"),
            dict(label="5 swapFDR+ecder", hs_mode="swapFDR", ars_mode="ecder",
                 note="control for 6/7: expect -42928"),
            dict(label="6 swapFDR+hmac256", hs_mode="swapFDR", ars_mode="hmac256",
                 note="FORGERY: HMAC-SHA256(ourFDR, record)"),
            dict(label="7 swapFDR+hmac1", hs_mode="swapFDR", ars_mode="hmac1",
                 note="HMAC-SHA1 variant"),
        ]
        report["cases"] = []
        for case in cases:
            res = await run_case(ld, fallback=fallback, **case)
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
    path = SNAP / f"record-craft5-{stamp}.json"
    path.write_text(json.dumps(report, indent=2, default=str), encoding="utf-8")
    print(f"\nevidence: {path}")
    print("end:", report.get("end_state"))
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
