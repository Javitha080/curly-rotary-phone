import asyncio, sys
from pymobiledevice3 import usbmux

async def _list():
    return await usbmux.list_devices()

def main():
    try:
        devs = asyncio.run(_list())
    except Exception as e:
        print(f"list_devices error: {type(e).__name__}: {e}")
        return 1
    if not devs:
        print("NO DEVICES in usbmux")
    for d in devs:
        print(f"  udid={getattr(d, 'serial', '?')} "
              f"props={getattr(d, 'properties', {})}")
    return 0

if __name__ == "__main__":
    sys.exit(main())
