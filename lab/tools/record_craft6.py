"""Crafted-record probe run #6 -- LATCH DEFEAT (H1 settler).

Run #5 proved the DRM session latches the FIRST-ingested serverKP (echo
pinned to case 1's real KP across all 7 cases; later swaps ignored because
the session never regenerated - generateSession: regenerates only at age
>= 0x12d = 301 s, gate111 0x100328d86).

This run sleeps 320 s BEFORE EVERY case so each case gets a brand-new
session, then makes the FORGED handshake the FIRST ingest:

  1 fresh-swapKP+ecder     serverKP=OURS first-ingest + ECDSA(record, ourkey)
                           oracles: echo==OURS? status != -42928?
  2 fresh-swapKP+ecraw     same, raw r||s 64 B signature variant
  3 fresh-real+ecder       CONTROL: fresh session + real handshake, our ECDSA
                           -> must be -42928 (validates the oracle)
  4 fresh-swapKP+FDR+hmac  serverKP=OURS + FDRBlob=OURS, ARS=HMAC-SHA256

Decision table (H1 vs H2):
  echo==OURS + status != -42928  -> H1: verify key IS the latched serverKP;
                                     forgeable handshake = forged verify key
  echo==OURS + status == -42928  -> key is NOT serverKP -> H2 (device/SEP
                                     derived, e.g. UIK) - Track A closes
  echo!=OURS (ingest rejected)   -> our serverKP format (KP_C=SHA1(X||Y)
                                     guess) invalid -> fix the C field first
  state flip / NO ERROR          -> stop, inspect

Evidence: lab/snapshots/record-craft6-<stamp>.json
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

import record_craft4 as base  # noqa: E402
import record_craft5 as r5  # noqa: E402  (forge/_hex/get_hs reuse)
import requests  # noqa: E402
from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

import activation as act  # noqa: E402

LAB = HERE.parent
SNAP = LAB / "snapshots"

OUR_FDR = os.urandom(32)
SLEEP_S = 320  # > 0x12d (301 s) session regen age


def pick_ars(mode: str, value_bytes: bytes) -> str | None:
    if mode == "ecder":
        return base64.b64encode(base.sign_ecdsa(value_bytes, raw=False)).decode()
    if mode == "ecraw":
        return base64.b64encode(base.sign_ecdsa(value_bytes, raw=True)).decode()
    if mode == "hmac256":
        return base64.b64encode(
            hmac.new(OUR_FDR, value_bytes, hashlib.sha256).digest()).decode()
    if mode == "hmac1":
        return base64.b64encode(
            hmac.new(OUR_FDR, value_bytes, hashlib.sha1).digest()).decode()
    return None


async def run_case(ld, *, label: str, hs_modes: list, ars_mode: str,
                   note: str, fallback: bytes, sleep_before: int) -> dict:
    out: dict = {"label": label, "note": note, "hs_modes": hs_modes,
                 "ars_mode": ars_mode, "sleep_before": sleep_before}
    print(f"\n--- {label}  ({note})")

    if sleep_before:
        print(f"  sleeping {sleep_before}s for session age-out (>301s) ...")
        await asyncio.sleep(sleep_before)

    t0 = dt.datetime.now()
    sess = await base.get_session_info(ld)
    if sess is None:
        out["error"] = "session info refused"
        return out
    out["sess_keys"] = sorted(sess)

    hs_bytes, hs_src = await r5.get_hs(sess, fallback)
    out["hs_source"] = hs_src

    if hs_modes:
        fed_real = plistlib.loads(hs_bytes)
        fed = hs_bytes
        for mode in hs_modes:
            fed, chk = r5.forge(plistlib.loads(fed), mode)
            out.update(chk)
        out["forge_chain"] = hs_modes
    else:
        fed = hs_bytes
        fed_real = plistlib.loads(hs_bytes)
    out["orig_kp_hex"] = r5._hex(fed_real.get("serverKP"))
    out["fed_kp_hex"] = r5._hex(plistlib.loads(fed).get("serverKP"))
    print(f"  hs={hs_src} chain={out.get('forge_chain', ['real'])} "
          f"fed_kp={str(out.get('fed_kp_hex'))[:32]}...")

    info = await act.command(ld, "CreateTunnel1ActivationInfoRequest", fed)
    out["info_error"] = act.innermost(info) if "Error" in info else None
    value_out = info.get("Value") if isinstance(info.get("Value"), dict) else {}
    out["echo_keys"] = sorted(value_out) if value_out else []
    echo_kp = value_out.get("serverKP")
    out["echo_kp_hex"] = r5._hex(echo_kp)
    if echo_kp is not None:
        out["echo_matches_fed"] = echo_kp == plistlib.loads(fed).get("serverKP")
        out["echo_matches_orig"] = echo_kp == fed_real.get("serverKP")
        out["echo_is_ours"] = echo_kp == base.OUR_SERVER_KP
    print(f"  info_err={out['info_error']} echo=fed:{out.get('echo_matches_fed')} "
          f"ours:{out.get('echo_is_ours')} "
          f"echo_kp={str(out.get('echo_kp_hex'))[:32]}...")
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
    ars = pick_ars(ars_mode, value_bytes)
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
    out["elapsed_s"] = round((dt.datetime.now() - t0).total_seconds(), 1)
    print(f"    readback: AS={state} BS={brick} MA={ma_state} "
          f"({out['elapsed_s']}s)")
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
        "sleep_before_each_case": SLEEP_S,
        "start_state": {},
    }
    try:
        report["start_state"] = {
            "ActivationState": await ld.get_value(key="ActivationState"),
            "BrickState": await ld.get_value(key="BrickState"),
        }
        print("start:", report["start_state"])

        cases = [
            dict(label="1 fresh-swapKP+ecder", hs_modes=["swapKP"],
                 ars_mode="ecder", sleep_before=SLEEP_S,
                 note="LATCH DEFEAT: OUR_KP first ingest + our ECDSA"),
            dict(label="2 fresh-swapKP+ecraw", hs_modes=["swapKP"],
                 ars_mode="ecraw", sleep_before=SLEEP_S,
                 note="raw r||s 64B variant under OUR_KP"),
            dict(label="3 fresh-real+ecder (control)", hs_modes=[],
                 ars_mode="ecder", sleep_before=SLEEP_S,
                 note="fresh real handshake + our ECDSA -> expect -42928"),
            dict(label="4 fresh-swapKP+FDR+hmac256",
                 hs_modes=["swapKP", "swapFDR"], ars_mode="hmac256",
                 sleep_before=SLEEP_S,
                 note="OUR_KP + OUR_FDR latched, HMAC-SHA256 ARS"),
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
    path = SNAP / f"record-craft6-{stamp}.json"
    path.write_text(json.dumps(report, indent=2, default=str),
                    encoding="utf-8")
    print(f"\nevidence: {path}")
    print("end:", report.get("end_state"))
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
