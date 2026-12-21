"""LIVE: read the IODeviceTree properties that decide DeviceType._should_hactivate.

Decision tree (decoded from -[DeviceType init]):
  ON if any of:
    A/B: all four present in :/chosen AND effective-production-status-ap==0
         AND certificate-security-mode==1 AND effective-security-mode-sep==1
         (certificate-production-status either 0 or 1)
    internal build: getBoolAnswer("ShouldHactivate")
    product_type contains "iFPGA"
    HWModelStr ends "DEV"
    :/product allow-hactivation == 1
  OFF if: boot-arg / killfile / NSUserDefaults DisableHactivation / VM fairplay

Queries diagnostics_relay IORegistry (plane=IODeviceTree) for /chosen and
/product, prints the raw properties and evaluates the tree.
"""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")


async def amain() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.diagnostics import DiagnosticsService

    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    out = {}
    try:
        svc = DiagnosticsService(ld)
        for plane, name in (("IODeviceTree", "chosen"), ("IODeviceTree", "product")):
            try:
                resp = await asyncio.wait_for(
                    svc.ioregistry(plane=plane, name=name), timeout=20)
                out[name] = resp
                print(f"\n=== {plane}:{name} ===")
                print(json.dumps(resp, indent=2, default=str)[:6000])
            except Exception as e:  # noqa: BLE001
                print(f"\n=== {plane}:{name} EXC {type(e).__name__}: {e}")
                out[name] = f"EXC {type(e).__name__}: {e}"

        # also try full plane in case name filter misses
        if not isinstance(out.get("chosen"), dict):
            try:
                resp = await asyncio.wait_for(svc.ioregistry(plane="IODeviceTree"), timeout=30)
                out["full_plane"] = resp
                txt = json.dumps(resp, indent=2, default=str)
                print(f"\n=== full IODeviceTree ({len(txt)} bytes) ===")
                # extract just the keys we care about
                for key in ("certificate-production-status",
                            "effective-production-status-ap",
                            "certificate-security-mode",
                            "effective-security-mode-sep",
                            "allow-hactivation", "ucrt-enforced",
                            "soc-generation"):
                    idx = txt.find(key)
                    if idx >= 0:
                        print(f"  ...{txt[max(0,idx-120):idx+200]}...")
                    else:
                        print(f"  {key}: NOT FOUND in plane dump")
            except Exception as e:  # noqa: BLE001
                print(f"full plane EXC {type(e).__name__}: {e}")

        out_path = C.SNAPSHOTS / f"ioreg-chosen-{C.stamp()}.json"
        out_path.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
        print(f"\n[*] evidence: {out_path}")
    finally:
        try:
            await ld.close()
        except Exception:
            pass
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
