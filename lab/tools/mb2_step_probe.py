"""Isolate which lockdown service blocks the backup flow on the unactivated device."""
import os

import asyncio
import traceback

from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.afc import AfcService
from pymobiledevice3.services.mobilebackup2 import Mobilebackup2Service
from pymobiledevice3.services.notification_proxy import NotificationProxyService

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")


async def try_step(name, coro):
    try:
        r = await coro
        print(f"OK   {name}: {r!r}")
    except Exception as e:
        print(f"FAIL {name}: {type(e).__name__}: {e}")
        traceback.print_exc()


async def main():
    ld = await create_using_usbmux(serial=UDID)
    print("lockdown OK, udid", ld.udid)

    # 1. MobileBackup2 handshake
    try:
        svc = Mobilebackup2Service(ld)
        await svc.connect()
        print("OK   mobilebackup2 connect")
        try:
            enc = await svc.get_will_encrypt()
            print("OK   will_encrypt:", enc)
        except Exception as e:
            print("FAIL will_encrypt:", type(e).__name__, e)
        await svc.aclose()
        print("OK   mobilebackup2 closed")
    except Exception as e:
        print("FAIL mobilebackup2 connect:", type(e).__name__, e)
        traceback.print_exc()

    # 2. NotificationProxy
    try:
        async with NotificationProxyService(ld) as np:
            print("OK   notification_proxy")
    except Exception as e:
        print("FAIL notification_proxy:", type(e).__name__, e)

    # 3. AFC
    try:
        async with AfcService(ld) as afc:
            print("OK   afc", await afc.get_device_info())
    except Exception as e:
        print("FAIL afc:", type(e).__name__, e)

    # 4. house_arrest
    try:
        async with AfcService(ld, service_name="com.apple.mobile.house_arrest") as ha:
            print("OK   house_arrest")
    except Exception as e:
        print("FAIL house_arrest:", type(e).__name__, e)


asyncio.run(main())
