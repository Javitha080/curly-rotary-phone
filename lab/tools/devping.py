"""Pin device identity + basic state (guard against the second phone)."""
import os

import asyncio, json, sys

async def main():
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.exceptions import PyMobileDevice3Exception
    try:
        ld = await create_using_usbmux(
            serial = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>"), connection_type="USB")
    except Exception as e:
        print(f"CONNECT FAIL: {type(e).__name__}: {e}")
        return 1
    try:
        vals = {}
        for k in ("DeviceName", "ProductVersion", "ProductType",
                  "UniqueDeviceID", "SerialNumber", "ActivationState",
                  "BrickState", "PasswordProtected"):
            try:
                vals[k] = await ld.get_value(k)
            except Exception as e:
                vals[k] = f"<err {type(e).__name__}>"
        print(json.dumps(vals, indent=2, default=str))
    finally:
        try:
            ld.close()
        except Exception:
            pass
    return 0

sys.exit(asyncio.run(main()))
