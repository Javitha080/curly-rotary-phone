import os

import asyncio, json, warnings, time
warnings.filterwarnings("ignore")
from pymobiledevice3.lockdown import create_using_usbmux

WANT = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
KEYS = ("ProductType","ProductVersion","BuildVersion","UniqueDeviceID","SerialNumber",
        "ActivationState","BrickState","ActivationEpoch","LastActivated",
        "IsUnactivated","SoftwareBehavior","RegionInfo","DeviceColor")

async def main():
    try:
        d = await create_using_usbmux(serial=WANT)
    except TypeError:
        d = await create_using_usbmux()
    out = {}
    for k in KEYS:
        try:
            out[k] = await d.get_value(key=k)
        except Exception as e:
            out[k] = f"<{type(e).__name__}: {e}>"
    if out.get("UniqueDeviceID") != WANT:
        raise SystemExit(f"WRONG DEVICE: {out.get('UniqueDeviceID')}")
    print(json.dumps(out, indent=2, default=str))
    ts = time.strftime("%Y%m%d-%H%M%S")
    p = f"lab/snapshots/post-captive-{ts}.json"
    open(p, "w", encoding="utf-8").write(json.dumps(out, indent=2, default=str))
    print("wrote", p)

asyncio.run(main())
