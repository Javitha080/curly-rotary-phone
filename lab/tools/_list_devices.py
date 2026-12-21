import os

import asyncio, warnings
warnings.filterwarnings("ignore")
from pymobiledevice3 import usbmux
from pymobiledevice3.lockdown import create_using_usbmux

TARGET = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")

async def probe(serial):
    try:
        lk = await create_using_usbmux(serial=serial) if serial else await create_using_usbmux()
        rows = [
            ("arg", serial or "<default>"),
            ("identifier", lk.identifier),
            ("product_type", lk.product_type),
            ("product_version", lk.product_version),
            ("build", lk.product_build_version),
            ("device_class", str(lk.device_class)),
            ("hardware_model", lk.hardware_model),
            ("display_name", lk.display_name),
        ]
        for k, v in rows:
            print(f"    {k:16s} = {v}")
    except Exception as e:
        print(f"    ERR for {serial!r}: {type(e).__name__}: {e}")

async def main():
    devs = await usbmux.list_devices()
    if asyncio.iscoroutine(devs):
        devs = await devs
    print(f"usbmux devices: {len(devs)}")
    for d in devs:
        print("  raw:", str(d), "| serial:", getattr(d, "serial", None))
    print("\n-- default selection --")
    await probe(None)
    print("\n-- explicit target --")
    await probe(TARGET)

asyncio.run(main())
