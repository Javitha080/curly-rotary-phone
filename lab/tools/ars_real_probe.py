"""ars_real_probe -- submit the DEVICE'S OWN signActRequest as ARS.

H1/H2 decisive live test. No albert needed: CreateTunnel1ActivationInfo
works offline (record_craft6 captured echo_keys without the host POST).

Model under test: signActRequest (16 B, produced at actinfo creation)
= Sign/MAC(session_key, <actinfo bytes>). If so, submitting those exact
bytes as Value with ARS=signActRequest should PASS the -42928 gate.

Cases (one session, actinfo created ONCE, then submit variants; if the
session is single-shot the later cases will report Invalid session and
we learn that too):

  1 raw-actinfo-bin   Value=plist_bin(value_out)      ARS=signActRequest
  2 raw-actinfo-xml   Value=plist_xml(value_out)      ARS=signActRequest
  3 wrapped-bin       Value=plist_bin({ActivationRecord: value_out})
  4 baseline          Value=make_record(...)          ARS=signActRequest
  5 rk-actinfo        Value=plist_bin(value_out)      ARS=RKSignature
  6 fp-actinfo        Value=plist_bin(value_out)      ARS=FairPlaySignature

Any status != -42928 (and != -42940/-42916) = CONSTRUCTION LEAK.
State flip / NO ERROR = stop and inspect.

Evidence: lab/snapshots/ars-real-probe-<stamp>.json
Does NOT modify record_craft*.
"""
from __future__ import annotations

import asyncio
import base64
import datetime as dt
import json
import pathlib
import plistlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import record_craft4 as base  # noqa: E402
import record_craft5 as r5  # noqa: E402
from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

import activation as act  # noqa: E402

LAB = HERE.parent
SNAP = LAB / "snapshots"
FMTS = {"bin": plistlib.FMT_BINARY, "xml": plistlib.FMT_XML}


def b64(v) -> str | None:
    if isinstance(v, (bytes, bytearray)):
        return base64.b64encode(bytes(v)).decode()
    return None


async def make_actinfo(ld, fallback: bytes) -> tuple[dict, bytes, str]:
    """Fresh session + handshake -> CreateTunnel1ActivationInfo -> value_out."""
    sess = await base.get_session_info(ld)
    if sess is None:
        raise RuntimeError("session info refused")
    hs_bytes, hs_src = await r5.get_hs(sess, fallback)
    info = await act.command(ld, "CreateTunnel1ActivationInfoRequest", hs_bytes)
    if "Error" in info:
        raise RuntimeError("actinfo fail: %s" % act.innermost(info))
    value_out = info.get("Value") if isinstance(info.get("Value"), dict) else {}
    return value_out, hs_bytes, hs_src


async def submit(ld, value_bytes: bytes, ars: str | None) -> dict:
    payload: dict = {"Command": "HandleActivationInfoWithSessionRequest",
                     "Value": value_bytes}
    if ars is not None:
        payload["ActivationResponseHeaders"] = {"ARS": ars}
    result = await act.send(ld, payload)
    inner = act.innermost(result)
    state, brick, ma = await base.readback(ld)
    return {"innermost": inner, "raw": repr(result)[:1200],
            "activation_state": state, "brick_state": brick, "ma_state": ma}


async def main() -> int:
    stamp = dt.datetime.now().strftime("%Y%m%d-%H%M%S")
    ld = await create_using_usbmux(serial=base.UDID, connection_type="USB")
    fallback = base.newest_handshake()
    report: dict = {"generated": stamp, "udid_suffix": base.UDID[-8:],
                    "handshake_fallback": base.newest_handshake_path().name,
                    "start_state": {}}
    try:
        report["start_state"] = {
            "ActivationState": await ld.get_value(key="ActivationState"),
            "BrickState": await ld.get_value(key="BrickState"),
        }
        print("start:", report["start_state"])

        value_out, hs_bytes, hs_src = await make_actinfo(ld, fallback)
        print("actinfo ok src=%s keys=%s" % (hs_src, sorted(value_out)))

        sa = value_out.get("signActRequest")
        rk = value_out.get("RKSignature")
        fp = value_out.get("FairPlaySignature")
        report["actinfo"] = {
            "hs_source": hs_src,
            "keys": sorted(value_out),
            "signActRequest_hex": bytes(sa).hex() if sa else None,
            "signActRequest_len": len(sa) if sa else None,
            "RKSignature_len": len(rk) if rk else None,
            "FairPlaySignature_len": len(fp) if fp else None,
        }
        print("signActRequest=%s len=%s" % (
            bytes(sa).hex() if sa else None, len(sa) if sa else None))

        sa_b64 = b64(sa)
        rk_b64 = b64(rk)
        fp_b64 = b64(fp)

        # baseline record bytes (format check)
        randomness = None
        try:
            inner = plistlib.loads(value_out["ActivationInfoXML"])
            randomness = inner["ActivationRequestInfo"]["ActivationRandomness"]
            bb = inner.get("BasebandRequestInfo", {}) or {}
        except Exception:  # noqa: BLE001
            inner, bb = {}, {}

        def pick(name, fb):
            v = bb.get(name) or fb
            if isinstance(v, (bytes, bytearray)):
                v = v.decode("utf-8", "replace")
            return v or ""

        imei = pick("InternationalMobileEquipmentIdentity", base.IMEI1)
        imei2 = pick("InternationalMobileEquipmentIdentity2", base.IMEI2)
        meid = pick("MobileEquipmentIdentifier", base.MEID)
        serial = (inner.get("DeviceID", {}) or {}).get("SerialNumber") or base.SERIAL
        rec = base.make_record(randomness, imei, imei2, meid, serial)
        print("make_record len=%d head=%s" % (len(rec), rec[:8]))

        act_bin = plistlib.dumps(value_out, fmt=FMTS["bin"])
        act_xml = plistlib.dumps(value_out, fmt=FMTS["xml"])
        wrap_bin = plistlib.dumps({"ActivationRecord": value_out},
                                  fmt=FMTS["bin"])
        wrap_xml = plistlib.dumps({"ActivationRecord": value_out},
                                  fmt=FMTS["xml"])
        # ActivationInfoXML inner as record
        try:
            axml = plistlib.loads(value_out["ActivationInfoXML"])
            axml_bin = plistlib.dumps({"ActivationRecord": axml},
                                      fmt=FMTS["bin"])
        except Exception:  # noqa: BLE001
            axml_bin = b""

        cases = [
            ("1 raw-actinfo-bin", act_bin, sa_b64),
            ("2 raw-actinfo-xml", act_xml, sa_b64),
            ("3 wrapped-bin", wrap_bin, sa_b64),
            ("3b wrapped-xml", wrap_xml, sa_b64),
            ("3c axml-record-bin", axml_bin, sa_b64),
            ("4 baseline-record", rec, sa_b64),
            ("5 rk-actinfo", act_bin, rk_b64),
            ("6 fp-actinfo", act_bin, fp_b64),
        ]

        report["cases"] = []
        for label, vb, ars in cases:
            print("\n--- %s  vlen=%d ars=%s" % (
                label, len(vb), (ars or "")[:24]))
            try:
                res = await submit(ld, vb, ars)
            except Exception as e:  # noqa: BLE001
                res = {"innermost": "EXC: %s" % e}
            res["label"] = label
            res["value_len"] = len(vb)
            res["ars_head"] = (ars or "")[:24]
            report["cases"].append(res)
            print("    innermost: %s" % res.get("innermost"))
            print("    readback: AS=%s BS=%s MA=%s" % (
                res.get("activation_state"), res.get("brick_state"),
                res.get("ma_state")))
            inner = res.get("innermost") or ""
            if res.get("activation_state") in ("Activated", "FactoryActivated"):
                print("\n>>> STATE FLIP — stop")
                break
            if inner == "NO ERROR":
                print("\n>>> NO ERROR — inspect raw")
                break
            if "Invalid session" in inner or "invalid session" in inner:
                print("    (session consumed -> remaining cases need fresh "
                      "session; continuing anyway to confirm)")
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
    path = SNAP / f"ars-real-probe-{stamp}.json"
    path.write_text(json.dumps(report, indent=2, default=str),
                    encoding="utf-8")
    print("\nevidence: %s" % path)
    print("end:", report.get("end_state"))
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
