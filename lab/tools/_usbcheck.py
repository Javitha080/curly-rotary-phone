import asyncio

import pymobiledevice3.usbmux as u


async def main():
    devs = await u.list_devices()
    print("count:", len(devs))
    for d in devs:
        print(" ", d.serial, getattr(d, "connection_type", "?"))


asyncio.run(main())
