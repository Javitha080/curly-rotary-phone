import asyncio, warnings
warnings.filterwarnings("ignore")
from pymobiledevice3.lockdown import create_using_usbmux

async def main():
    d = await create_using_usbmux()
    print("attrs:", [a for a in dir(d) if not a.startswith("_")][:60])
    for k in ("ActivationState", "BrickState", "ProductVersion", "DeviceClass", "UniqueDeviceID"):
        try:
            print(" ", k, "=", d.get_value(k))
        except Exception as e:
            print(" ", k, "ERR", type(e).__name__, e)

asyncio.run(main())
