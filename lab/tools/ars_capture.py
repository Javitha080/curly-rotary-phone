"""ars_capture -- H1/H2 live settler: capture the ARS source, then submit.

gate136 proved the verify worker CALLS SecKeyCreateSignature (re-sign-and-
compare). The ARS must be a device-produced signature. Candidates:

  A) a signature field in CreateTunnel1ActivationInfoRequest response
  B) X-Apple-Signature header on the ACT_URL (deviceActivation) response
  C) X-Apple-Signature header on the drmHandshake response

This script runs the full documented flow (session -> handshake -> actinfo
-> ACT post), dumps EVERY response and header, then submits
HandleActivationInfoWithSessionRequest with each candidate as ARS.

Evidence: lab/logs/ars-capture-<stamp>.json + ars-hs-headers.json +
          ars-act-headers.json + ars-act-body.xml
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
import requests  # noqa: E402
from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

import activation as act  # noqa: E402

LAB = HERE.parent
LOGS = LAB / "logs"
STAMP = dt.datetime.now().strftime("%Y%m%d-%H%M%S")

DRM_URL = "https://albert.apple.com/deviceservices/drmHandshake"
ACT_URL = "https://albert.apple.com/deviceservices/deviceActivation"
UA = "MobileActivation/1.0"


def dump(name: str, obj) -> None:
    p = LOGS / f"ars-{name}-{STAMP}.json"
    try:
        p.write_text(json.dumps(obj, indent=2, default=repr),
                     encoding="utf-8", errors="replace")
    except Exception as e:  # noqa: BLE001
        p.write_text(repr(obj)[:8000], encoding="utf-8", errors="replace")
        print(f"  (dump fallback for {name}: {e})")
    print(f"  saved {p.name}")


async def main() -> int:
    report: dict = {"stamp": STAMP}
    print(f"=== ars_capture {STAMP} ===")

    ld = await create_using_usbmux(serial=base.UDID, connection_type="USB")
    report["start_state"] = {
        "ActivationState": await ld.get_value(key="ActivationState"),
        "BrickState": await ld.get_value(key="BrickState"),
    }
    print("start:", report["start_state"])

    # --- step 1: session info --------------------------------------------
    resp = await act.command(ld, "CreateTunnel1SessionInfoRequest")
    report["session_info"] = {k: (repr(v)[:200] if k != "Value" else
                                  f"<dict {len(v)} keys>"
                                  if isinstance(v, dict) else repr(v)[:200])
                              for k, v in resp.items()}
    print("session_info keys:", list(resp.keys()))
    value = resp.get("Value")
    if not isinstance(value, dict):
        print("  REFUSED:", act.innermost(resp))
        dump("session", report)
        return 1
    print("  Value keys:", list(value.keys()))

    # --- step 2: drmHandshake (capture HEADERS) --------------------------
    try:
        hs = requests.post(
            DRM_URL, data=plistlib.dumps(value),
            headers={"Content-Type": "application/x-apple-plist",
                     "Accept": "application/xml", "User-Agent": UA,
                     "Expect": "100-continue"},
            timeout=30,
        )
        hs_headers = dict(hs.headers)
        report["handshake"] = {
            "status": hs.status_code, "len": len(hs.content),
            "headers": hs_headers,
        }
        dump("hs-headers", hs_headers)
        (LOGS / f"ars-hs-body-{STAMP}.bin").write_bytes(hs.content)
        print(f"handshake: HTTP {hs.status_code} {len(hs.content)} B, "
              f"{len(hs_headers)} headers")
        for k, v in hs_headers.items():
            if "sign" in k.lower() or "sig" in k.lower() or "key" in k.lower():
                print(f"  HDR {k}: {str(v)[:100]}")
    except Exception as e:  # noqa: BLE001
        print("handshake EXC:", e)
        report["handshake"] = {"error": repr(e)}
        hs = None

    if hs is None or hs.status_code != 200 or not hs.content:
        print("handshake failed -- cannot continue")
        dump("capture", report)
        return 1

    # --- step 3: activation info (FULL response) -------------------------
    info = await act.command(ld, "CreateTunnel1ActivationInfoRequest",
                             hs.content)
    report["actinfo_raw"] = repr(info)[:6000]
    print("actinfo keys:", list(info.keys()))
    if "Error" in info:
        print("  actinfo FAIL:", act.innermost(info))
        dump("capture", report)
        return 1

    value_out = info.get("Value") or {}
    if isinstance(value_out, dict):
        print("  Value keys:", list(value_out.keys()))
        # look for signature-ish fields anywhere in the response
        def find_sigs(obj, path=""):
            found = []
            if isinstance(obj, dict):
                for k, v in obj.items():
                    kl = str(k).lower()
                    if any(t in kl for t in ("sig", "ars", "sign", "key")):
                        found.append((path + "/" + str(k),
                                      repr(v)[:120]))
                    found.extend(find_sigs(v, path + "/" + str(k)))
            elif isinstance(obj, (list, tuple)):
                for i, v in enumerate(obj[:20]):
                    found.extend(find_sigs(v, f"{path}[{i}]"))
            return found
        sig_fields = find_sigs(info)
        report["actinfo_sig_fields"] = sig_fields
        print("  signature-ish fields:", len(sig_fields))
        for p, v in sig_fields[:20]:
            print(f"    {p} = {v}")

    # --- step 4: ACT post (capture HEADERS) -----------------------------
    act_headers: dict = {}
    try:
        ar = requests.post(
            ACT_URL,
            data={"activation-info": plistlib.dumps(value_out)},
            headers={"Accept": "application/xml", "User-Agent": UA,
                     "Expect": "100-continue"},
            timeout=30,
        )
        act_headers = dict(ar.headers)
        report["act_response"] = {
            "status": ar.status_code, "len": len(ar.content),
            "headers": act_headers,
            "body_head": ar.content[:500].decode("utf-8", "replace"),
        }
        dump("act-headers", act_headers)
        (LOGS / f"ars-act-body-{STAMP}.xml").write_bytes(ar.content)
        print(f"ACT: HTTP {ar.status_code} {len(ar.content)} B, "
              f"{len(act_headers)} headers")
        for k, v in act_headers.items():
            if "sign" in k.lower() or "sig" in k.lower() or "key" in k.lower():
                print(f"  HDR {k}: {str(v)[:100]}")
    except Exception as e:  # noqa: BLE001
        print("ACT EXC:", e)
        report["act_response"] = {"error": repr(e)}

    # --- collect ARS candidates ------------------------------------------
    candidates: dict[str, str | None] = {}

    # A: signature fields in actinfo response
    for p, v in (report.get("actinfo_sig_fields") or []):
        # extract base64-looking token
        tok = v.split("'")[1] if "'" in v else v
        if len(tok) > 40:
            candidates[f"actinfo:{p}"] = tok

    # B: X-Apple-Signature from ACT response
    for hk in ("X-Apple-Signature", "x-apple-signature"):
        if hk in act_headers:
            candidates["act_hdr:X-Apple-Signature"] = act_headers[hk]

    # C: X-Apple-Signature from handshake response
    hs_headers = report.get("handshake", {}).get("headers", {}) or {}
    for hk in ("X-Apple-Signature", "x-apple-signature"):
        if hk in hs_headers:
            candidates["hs_hdr:X-Apple-Signature"] = hs_headers[hk]

    # D: X-Apple-Sig-Key from ACT response (public key, not sig -- but check)
    for hk in ("X-Apple-Sig-Key", "x-apple-sig-key"):
        if hk in act_headers:
            candidates["act_hdr:X-Apple-Sig-Key"] = act_headers[hk]

    report["ars_candidates"] = {k: (v[:80] if v else None)
                                for k, v in candidates.items()}
    print(f"\nARS candidates: {len(candidates)}")
    for k, v in candidates.items():
        print(f"  {k}: {str(v)[:80]}")

    # --- step 5: submit with each candidate ------------------------------
    if not candidates:
        print("\nNO candidates found -- capturing only")
        dump("capture", report)
        return 0

    # build the V2 Value: use the device-built value_out wrapped as record
    # also try the protocol-notes build_record as fallback
    randomness = None
    try:
        inner = plistlib.loads(value_out["ActivationInfoXML"])
        randomness = inner["ActivationRequestInfo"]["ActivationRandomness"]
    except Exception:  # noqa: BLE001
        pass

    results: list[dict] = []
    for cname, ars_b64 in candidates.items():
        # try1: device-built value_out as the record
        for vlabel, vbytes in (
            ("device_value_out", plistlib.dumps(
                {"ActivationRecord": value_out}, fmt=plistlib.FMT_BINARY)),
            ("device_value_out_xml", plistlib.dumps(
                {"ActivationRecord": value_out}, fmt=plistlib.FMT_XML)),
        ):
            payload = {
                "Command": "HandleActivationInfoWithSessionRequest",
                "Value": vbytes,
                "ActivationResponseHeaders": {"ARS": ars_b64},
            }
            try:
                result = await act.send(ld, payload)
                innermost = act.innermost(result)
            except Exception as e:  # noqa: BLE001
                innermost = f"EXC: {e}"
            entry = {"candidate": cname, "value_mode": vlabel,
                     "value_len": len(vbytes),
                     "ars_head": str(ars_b64)[:60],
                     "result": innermost}
            results.append(entry)
            print(f"  [{cname} / {vlabel}] -> {innermost}")
            # stop early on anything that is NOT the usual -42928/-2
            if not any(t in innermost for t in
                       ("-42928", "-42901", "-42023", "-42916", "-42940",
                        "invalid key", "Invalid activation signature")):
                print("    *** NON-STANDARD RESULT -- inspect ***")
                report["interesting"] = entry
                dump("capture", report)
                # continue to collect all, but flag it

    report["submit_results"] = results
    dump("capture", report)

    # readback
    state, brick, ma = await base.readback(ld)
    print(f"readback: AS={state} BS={brick} MA={ma}")
    report["end_state"] = {"AS": state, "BS": brick, "MA": ma}
    dump("capture-final", report)
    return 0


if __name__ == "__main__":
    sys.exit(asyncio.run(main()))
