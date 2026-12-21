"""Raw diagnostics_relay IORegistry request variants -> full responses.

Goal: get PROPERTY VALUES for IODeviceTree:/chosen (certificate-production-
status, effective-production-status-ap, certificate-security-mode,
effective-security-mode-sep) and :/product (allow-hactivation).
pymobiledevice3's helper returns only Diagnostics.IORegistry (metadata only),
so dump the whole response for several request shapes.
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

REQUESTS = [
    {"Request": "IORegistry", "CurrentPlane": "IODeviceTree", "EntryName": "chosen"},
    {"Request": "IORegistry", "CurrentPlane": "IODeviceTree", "EntryName": "chosen",
     "IncludeProperties": True},
    {"Request": "IORegistry", "CurrentPlane": "IODeviceTree", "EntryName": "chosen",
     "Properties": True},
    {"Request": "IORegistry", "CurrentPlane": "IODeviceTree", "EntryName": "chosen",
     "IORegistryEntryProperties": True},
    {"Request": "IORegistryEntry", "EntryName": "chosen"},
    {"Request": "IORegistryEntryProperties", "EntryName": "chosen",
     "CurrentPlane": "IODeviceTree"},
    {"Request": "IORegistry", "CurrentPlane": "IODeviceTree", "EntryName": "chosen",
     "Properties": ["certificate-production-status", "effective-production-status-ap",
                    "certificate-security-mode", "effective-security-mode-sep"]},
]

KEYS = ("certificate-production-status", "effective-production-status-ap",
        "certificate-security-mode", "effective-security-mode-sep",
        "allow-hactivation", "boot-args", "root-nospec")


async def amain() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    results = []
    try:
        from pymobiledevice3.services.lockdown_service import LockdownService

        # raw plist channel on diagnostics_relay
        svc = await ld.start_lockdown_service("com.apple.mobile.diagnostics_relay")
        try:
            for req in REQUESTS:
                try:
                    resp = await asyncio.wait_for(svc.send_recv_plist(req), timeout=15)
                    txt = json.dumps(resp, default=str)
                    found = {k: txt[max(0, txt.find(k) - 80): txt.find(k) + 220]
                             for k in KEYS if k in txt}
                    print(f"\n### {req}")
                    print(f"  len={len(txt)} status={resp.get('Status')!r} "
                          f"keys={sorted(resp.keys())}")
                    if found:
                        for k, ctx in found.items():
                            print(f"  HIT {k}: ...{ctx}...")
                    else:
                        # show structure of Diagnostics
                        d = resp.get("Diagnostics")
                        if isinstance(d, dict):
                            print(f"  Diagnostics keys={sorted(d.keys())}")
                            ir = d.get("IORegistry")
                            if isinstance(ir, dict):
                                print(f"  IORegistry keys={sorted(ir.keys())}")
                    results.append({"req": req, "resp": resp})
                except Exception as e:  # noqa: BLE001
                    print(f"\n### {req}\n  EXC {type(e).__name__}: {e}")
                    results.append({"req": req, "exc": f"{type(e).__name__}: {e}"})
        finally:
            try:
                await svc.close()
            except Exception:
                pass

        out = C.SNAPSHOTS / f"ioreg-raw-{C.stamp()}.json"
        out.write_text(json.dumps(results, indent=2, default=str), encoding="utf-8")
        print(f"\n[*] evidence: {out}")
    finally:
        try:
            await ld.close()
        except Exception:
            pass
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
