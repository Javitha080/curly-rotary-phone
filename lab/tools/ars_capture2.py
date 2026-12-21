"""ars_capture2 -- H1/H2 settler using the CAPTURED handshake (no live net).

albert.apple.com is unreachable from the PC (TCP timeout to 17.179.124.120),
but hs-resp-20261214-210530.bin is a real captured drmHandshake body and
CreateTunnel1ActivationInfoRequest accepts it (record_craft6 fallback proof).

The actinfo response contains SEVEN fields including signActRequest (16 B),
RKSignature (69 B DER ECDSA), FairPlaySignature, serverKP. One of these IS
the ARS that HandleActivationInfoWithSessionRequest expects in
ActivationResponseHeaders.ARS (base64).

Plan:
  1. CreateTunnel1SessionInfoRequest (fresh)
  2. CreateTunnel1ActivationInfoRequest(captured_handshake_body)
  3. dump full response
  4. submit V2 message with EACH field base64-encoded as ARS
  5. watch for status != -42928 (or any state change)

Evidence: lab/logs/ars2-<stamp>.json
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

import record_craft4 as base  # noqa: E402  (adds protocol-notes lib to path)
from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

import activation as act  # noqa: E402

LAB = HERE.parent
LOGS = LAB / "logs"
STAMP = dt.datetime.now().strftime("%Y%m%d-%H%M%S")
HS_PATH = LOGS / "hs-resp-20261214-210530.bin"


def dump(name: str, obj) -> pathlib.Path:
    p = LOGS / f"ars2-{name}-{STAMP}.json"
    try:
        p.write_text(json.dumps(obj, indent=2, default=repr),
                     encoding="utf-8", errors="replace")
    except Exception:  # noqa: BLE001
        p.write_text(repr(obj)[:12000], encoding="utf-8", errors="replace")
    print(f"  saved {p.name}")
    return p


def b64(v) -> str:
    if isinstance(v, str):
        return v
    return base64.b64encode(bytes(v)).decode("ascii")


async def main() -> int:
    report: dict = {"stamp": STAMP, "handshake_src": HS_PATH.name}
    print(f"=== ars_capture2 {STAMP} ===")
    hs_body = HS_PATH.read_bytes()
    print(f"captured handshake body: {len(hs_body)} B")

    ld = await create_using_usbmux(serial=base.UDID, connection_type="USB")
    report["start_state"] = {
        "ActivationState": await ld.get_value(key="ActivationState"),
        "BrickState": await ld.get_value(key="BrickState"),
    }
    print("start:", report["start_state"])

    # --- step 1: fresh session ------------------------------------------
    resp = await act.command(ld, "CreateTunnel1SessionInfoRequest")
    value = resp.get("Value")
    if not isinstance(value, dict):
        print("session REFUSED:", act.innermost(resp))
        dump("capture", report)
        return 1
    print("session OK, Value keys:", list(value.keys()))

    # --- step 2: activation info with captured handshake -----------------
    info = await act.command(ld, "CreateTunnel1ActivationInfoRequest",
                             hs_body)
    report["actinfo_keys"] = list(info.keys()) if isinstance(info, dict) \
        else repr(info)[:500]
    print("actinfo keys:", report["actinfo_keys"])
    if "Error" in info:
        print("actinfo FAIL:", act.innermost(info))
        dump("capture", report)
        return 1

    value_out = info.get("Value") or {}
    if not isinstance(value_out, dict):
        print("no Value dict:", repr(value_out)[:300])
        dump("capture", report)
        return 1
    print("Value keys:", list(value_out.keys()))

    # describe every field
    fields: dict = {}
    for k, v in value_out.items():
        if isinstance(v, (bytes, bytearray)):
            fields[k] = {"len": len(v), "head_hex": bytes(v)[:24].hex()}
        elif isinstance(v, str):
            fields[k] = {"len": len(v), "head": v[:80]}
        else:
            fields[k] = {"type": type(v).__name__, "repr": repr(v)[:200]}
    report["fields"] = fields
    for k, m in fields.items():
        print(f"  {k}: {m}")

    dump("actinfo", report)

    # --- step 3: submit with each field as ARS ---------------------------
    # build device-value variants
    randomness = None
    try:
        inner = plistlib.loads(value_out["ActivationInfoXML"])
        randomness = inner["ActivationRequestInfo"]["ActivationRandomness"]
    except Exception:  # noqa: BLE001
        pass
    print("randomness:", randomness)

    # V2 Value = binary plist {"ActivationRecord": value_out}
    v_device = plistlib.dumps({"ActivationRecord": value_out},
                              fmt=plistlib.FMT_BINARY)
    # also try the protocol-notes record if randomness available
    v_crafted = None
    if randomness:
        try:
            v_crafted = base.make_record(
                randomness, base.IMEI1, base.IMEI2, base.MEID, base.SERIAL)
        except Exception as e:  # noqa: BLE001
            print("make_record failed:", e)

    # candidates: every bytes field, base64-encoded
    candidates: dict[str, str] = {}
    for k, v in value_out.items():
        if isinstance(v, (bytes, bytearray)) and len(v) > 0:
            candidates[f"field:{k}"] = b64(v)
        elif isinstance(v, str) and len(v) > 20:
            candidates[f"field:{k}:str"] = v
    # also: concatenations and combos
    if "signActRequest" in value_out and "RKSignature" in value_out:
        sa = bytes(value_out["signActRequest"])
        rk = bytes(value_out["RKSignature"])
        candidates["combo:signAct+RK"] = b64(sa + rk)
        candidates["combo:RK+signAct"] = b64(rk + sa)

    print(f"\nARS candidates: {len(candidates)}")
    for k in candidates:
        print(f"  {k}")

    results: list[dict] = []
    for vlabel, vbytes in (("device", v_device),):
        if vbytes is None:
            continue
        for cname, ars in candidates.items():
            payload = {
                "Command": "HandleActivationInfoWithSessionRequest",
                "Value": vbytes,
                "ActivationResponseHeaders": {"ARS": ars},
            }
            try:
                result = await act.send(ld, payload)
                im = act.innermost(result)
            except Exception as e:  # noqa: BLE001
                im = f"EXC: {e}"
            entry = {"value_mode": vlabel, "candidate": cname,
                     "ars_head": ars[:60], "result": im}
            results.append(entry)
            flag = ""
            if not any(t in im for t in
                       ("-42928", "-42901", "-42023", "-42916", "-42940",
                        "invalid key", "Invalid activation signature",
                        "-42900", "-42899")):
                flag = "  *** NON-STANDARD ***"
            print(f"  [{cname}] -> {im}{flag}")

    report["submit_results"] = results
    dump("submit", report)

    state, brick, ma = await base.readback(ld)
    print(f"readback: AS={state} BS={brick} MA={ma}")
    report["end_state"] = {"AS": state, "BS": brick, "MA": ma}
    dump("final", report)
    return 0


if __name__ == "__main__":
    sys.exit(asyncio.run(main()))
