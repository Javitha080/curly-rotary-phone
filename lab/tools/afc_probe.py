"""Read-only AFC probe (async API)."""
import os

import asyncio

from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.afc import AfcService

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")


async def main():
    ld = await create_using_usbmux(serial=UDID)
    async with AfcService(ld) as afc:
        for p in ("/", "/private", "/private/var", "/private/var/mobile",
                  "/private/var/mobile/Library", "/private/var/mobile/Library/mad",
                  "/private/var/mobile/Library/mad/activation_records",
                  "/private/var/containers", "/private/var/containers/Data",
                  "/private/var/containers/Data/System"):
            try:
                entries = await afc.listdir(p)
                print("DIR  %s -> %s" % (p, entries[:40]))
            except Exception as e:
                print("ERR  %s -> %s: %s" % (p, type(e).__name__, e))


asyncio.run(main())
