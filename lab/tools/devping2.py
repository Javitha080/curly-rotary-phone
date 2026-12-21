"""Debug: why did get_value return {} for every key?
1) usbmux device list (catch the 2nd phone / stale entries)
2) connect pinned to our UDID, print udid actually used
3) get_value() whole-dict + per-key with raw types
"""
import os

import asyncio, json, sys

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")

async def main():
    try:
        from pymobiledevice3 import usbmux
        devs = usbmux.list_devices()
        print("usbmux devices:")
        for d in devs:
            print("  ", getattr(d, "serial", "?"), "pid=", getattr(d, "product_id", "?"),
                  "conn=", getattr(d, "connection_type", "?"))
    except Exception as e:
        print("list_devices ERR", type(e).__name__, e)

    from pymobiledevice3.lockdown import create_using_usbmux
    try:
        ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    except Exception as e:
        print("CONNECT FAIL:", type(e).__name__, e)
        return 1
    print("connected; ld attrs udid=", getattr(ld, "udid", None),
          "handle=", getattr(ld, "handle", None),
          "hostname=", getattr(ld, "hostname", None))
    try:
        allv = await ld.get_value()
        print("get_value() ->", type(allv).__name__,
              "len=", len(allv) if hasattr(allv, "__len__") else "?")
        if isinstance(allv, dict) and allv:
            for k in ("DeviceName", "ProductVersion", "UniqueDeviceID",
                      "ActivationState", "BrickState"):
                print("  ", k, "=", repr(allv.get(k))[:120])
        else:
            print("  raw:", repr(allv)[:400])
        for k in ("DeviceName", "ProductVersion", "ActivationState"):
            try:
                v = await ld.get_value(k)
                print(f"get_value({k}) -> {type(v).__name__} {repr(v)[:200]}")
            except Exception as e:
                print(f"get_value({k}) ERR {type(e).__name__}: {e}")
    finally:
        try:
            ld.close()
        except Exception:
            pass
    return 0

sys.exit(asyncio.run(main()))
