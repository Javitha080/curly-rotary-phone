"""dev_check — quick USB lockdown sanity: values + service reachability"""
import asyncio, json, sys

async def main():
    from pymobiledevice3.lockdown import create_using_usbmux
    out = {"usb": True}
    try:
        lkd = await create_using_usbmux()
    except Exception as e:
        print(json.dumps({"usb": False, "err": str(e)}, indent=2)); return
    for k in ("DeviceName", "ActivationState", "BrickState", "productVersion",
              "UniqueDeviceID", "SerialNumber", "BatteryCurrentCapacity"):
        try:
            out[k] = await lkd.get_value(k)
        except Exception as e:
            out[k] = f"ERR: {e}"
    # service reachability: activation + diagnostics (fast, no image mount)
    for svc in ("com.apple.mobileactivationd", "com.apple.afc",
                "com.apple.mobile.diagnostics_relay"):
        try:
            c = await lkd.start_lockdown_service(svc)
            out[f"svc:{svc}"] = "OPEN"
            try: await c.close()
            except Exception: pass
        except Exception as e:
            out[f"svc:{svc}"] = f"REFUSED: {e}"
    print(json.dumps(out, indent=2, default=str))

asyncio.run(main())
