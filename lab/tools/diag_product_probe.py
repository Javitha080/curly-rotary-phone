"""Live probe of IODeviceTree:/product properties via diagnostics_relay (read-only)."""
import os

import asyncio
import json

from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.diagnostics import DiagnosticsService

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")


async def main():
    ld = await create_using_usbmux(serial=UDID)
    ds = DiagnosticsService(ld)
    for kw in (
        {"plane": "IODeviceTree", "name": "product"},
        {"plane": "IODeviceTree", "name": "product", "ioclass": "IOPlatformDevice"},
        {"plane": "IODeviceTree", "name": "chosen"},
        {"plane": "IODeviceTree", "name": "arm-io"},
    ):
        try:
            res = await ds.ioregistry(**kw)
            print("== QUERY", kw, "==")
            print(json.dumps(res, indent=1, default=str)[:8000])
        except Exception as e:
            print("ERR", kw, type(e).__name__, e)


asyncio.run(main())
