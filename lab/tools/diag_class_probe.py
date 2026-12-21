"""Query diagnostics ioregistry by class and search property dicts for ucrt_enforced."""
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
        {"ioclass": "IOPlatformDevice"},
        {"plane": "IODeviceTree", "ioclass": "IOPlatformDevice"},
        {"ioclass": "AppleARMIIController"},
    ):
        try:
            res = await ds.ioregistry(**kw)
            print("== QUERY", kw, "type=", type(res).__name__)
            if isinstance(res, dict):
                print("keys:", list(res.keys())[:50])
                txt = json.dumps(res, default=str)
                for needle in ("ucrt", "production", "hactivation", "soc_generation"):
                    i = txt.find(needle)
                    print("  %-16s at %s -> %s" % (needle, i, txt[max(0, i - 80):i + 120] if i >= 0 else ""))
            else:
                print(repr(res)[:2000])
        except Exception as e:
            print("ERR", kw, type(e).__name__, e)


asyncio.run(main())
