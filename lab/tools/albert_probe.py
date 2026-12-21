#!/usr/bin/env python3
"""Albert session probe: the online half of tr4mpass Path B, measured.

tr4mpass `session_online.c` does four stages:

    1  CreateTunnel1SessionInfoRequest          (device)
    2  POST plist(Value) -> /drmHandshake       (Apple)
    3  CreateTunnel1ActivationInfoRequest       (device)
    4  POST activation-info -> /deviceActivation (Apple)

This tool runs the same sequence against the connected device and records what
each stage actually returns. It does not submit an activation record and does
not change device state. Stage 4 is optional (`--post-activation`); Apple's
answer there is the "Activation Lock" buddyml page on a locked device.

Usage:
    python lab/tools/albert_probe.py
    python lab/tools/albert_probe.py --post-activation

Evidence: lab/snapshots/albert-probe-<stamp>.json
The saved JSON contains session lengths and top-level keys only; the session
blob itself is not written to disk.
"""
from __future__ import annotations

import argparse
import asyncio
import datetime as dt
import json
import pathlib
import plistlib
import sys

import requests

ROOT = pathlib.Path(__file__).resolve().parents[2]
NOTES = ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))

import activation as act  # noqa: E402

SERVICE = "com.apple.mobileactivationd"
DRM_URL = "https://albert.apple.com/deviceservices/drmHandshake"
ACT_URL = "https://albert.apple.com/deviceservices/deviceActivation"
UA = "iOS Device Activation (MobileActivation-592.103.2)"


def stamp() -> str:
    return dt.datetime.now().strftime("%Y%m%d-%H%M%S")


def top_keys(data: bytes) -> list[str] | None:
    try:
        value = plistlib.loads(data)
    except Exception:
        return None
    if isinstance(value, dict):
        return sorted(value)
    return [type(value).__name__]


async def main() -> int:
    ap = argparse.ArgumentParser(description="tr4mpass online stage probe")
    ap.add_argument("--post-activation", action="store_true",
                    help="also POST stage 4 to /deviceActivation")
    ap.add_argument("--timeout", type=int, default=30)
    args = ap.parse_args()

    device = json.loads((ROOT / "lab" / "device-info.json").read_text(encoding="utf-8"))
    udid = device["UniqueDeviceID"]
    serial = device["SerialNumber"]

    report: dict = {
        "generated": dt.datetime.now().isoformat(timespec="seconds"),
        "device": {
            "product_type": device.get("ProductType"),
            "version": device.get("ProductVersion"),
            "build": device.get("BuildVersion"),
            "serial_suffix": serial[-4:] if serial else None,
            "activation_state": device.get("ActivationState"),
        },
        "stages": {},
    }

    ld = await act.create_using_usbmux()
    try:
        # Stage 1
        resp = await act.command(ld, "CreateTunnel1SessionInfoRequest")
        value = resp.get("Value")
        if not isinstance(value, dict):
            report["stages"]["1_session_info"] = {
                "ok": False, "error": act.innermost(resp),
            }
            print("stage 1 failed:", act.innermost(resp))
            return 1

        blob = plistlib.dumps(value)
        report["stages"]["1_session_info"] = {
            "ok": True,
            "keys": sorted(value),
            "lengths": {k: len(v) for k, v in value.items() if isinstance(v, (bytes, str))},
            "xml_bytes": len(blob),
        }
        print(f"stage 1 ok: keys={sorted(value)} xml={len(blob)} B")

        # Stage 2
        hs = requests.post(
            DRM_URL,
            data=blob,
            headers={
                "Content-Type": "application/x-apple-plist",
                "Accept": "application/xml",
                "User-Agent": UA,
                "Expect": "100-continue",
            },
            timeout=args.timeout,
        )
        report["stages"]["2_drm_handshake"] = {
            "status": hs.status_code,
            "bytes": len(hs.content),
            "content_type": hs.headers.get("Content-Type"),
            "top_keys": top_keys(hs.content),
        }
        print(f"stage 2: HTTP {hs.status_code} {len(hs.content)} B type={hs.headers.get('Content-Type')}")
        print(f"         top-level keys: {top_keys(hs.content)}")
        if hs.status_code != 200 or not hs.content:
            return 1

        # Stage 3
        info = await act.command(ld, "CreateTunnel1ActivationInfoRequest", hs.content)
        if "Error" in info:
            report["stages"]["3_activation_info"] = {
                "ok": False, "error": act.innermost(info),
            }
            print("stage 3 failed:", act.innermost(info))
        else:
            value_out = info["Value"]
            inner = plistlib.loads(value_out["ActivationInfoXML"])
            report["stages"]["3_activation_info"] = {
                "ok": True,
                "keys": sorted(value_out),
                "activation_info_keys": sorted(inner),
                "activation_request_info_keys": sorted(inner.get("ActivationRequestInfo", {})),
                "activation_state": inner.get("ActivationRequestInfo", {}).get("ActivationState"),
                "has_randomness": "ActivationRandomness" in inner.get("ActivationRequestInfo", {}),
                "xml_bytes": len(value_out["ActivationInfoXML"]),
            }
            print(f"stage 3 ok: value keys={sorted(value_out)}")
            print(f"         activation state={report['stages']['3_activation_info']['activation_state']} "
                  f"randomness_present={report['stages']['3_activation_info']['has_randomness']}")

            # Stage 4 (optional)
            if args.post_activation:
                ar = requests.post(
                    ACT_URL,
                    data={"activation-info": plistlib.dumps(value_out)},
                    headers={"Accept": "application/xml", "User-Agent": UA,
                             "Expect": "100-continue"},
                    timeout=args.timeout,
                )
                body = ar.content
                is_buddyml = (
                    body[:5] == b"<xmlu"                      # XML buddyml document
                    or b"<xmlui" in body[:256]
                    or (body[:8] == b"bplist00" and b"buddyml" in body[:64])
                )
                report["stages"]["4_device_activation"] = {
                    "status": ar.status_code,
                    "bytes": len(body),
                    "content_type": ar.headers.get("Content-Type"),
                    "first_bytes": body[:32].hex(),
                    "head_text": body[:48].decode("utf-8", "replace"),
                    "looks_like_buddyml": is_buddyml,
                }
                print(f"stage 4: HTTP {ar.status_code} {len(body)} B type={ar.headers.get('Content-Type')}")
                print(f"         first bytes: {body[:32].hex()}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    out = ROOT / "lab" / "snapshots" / f"albert-probe-{stamp()}.json"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(report, indent=2), encoding="utf-8")
    print(f"evidence: {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
