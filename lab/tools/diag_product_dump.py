"""Dump the full IODeviceTree /product property dict from the live device."""
import os

import asyncio
import json

from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.diagnostics import DiagnosticsService

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")


async def main():
    ld = await create_using_usbmux(serial=UDID)
    ds = DiagnosticsService(ld)
    res = await ds.ioregistry(name="product")
    with open("lab/logs/product-props-24B156.json", "w") as f:
        json.dump(res, f, indent=1, default=str)
    print("keys:", len(res))
    print("has ucrt_enforced:", "ucrt_enforced" in res)
    for k in sorted(res):
        if any(s in k.lower() for s in ("ucrt", "production", "security", "hactiv", "cert")):
            print("MATCH", k, "=", res[k])
    print("all keys:")
    print("\n".join(sorted(res.keys())))


asyncio.run(main())
