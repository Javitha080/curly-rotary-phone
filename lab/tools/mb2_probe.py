"""Probe MobileBackup2 service availability on the unactivated device (read-only calls)."""
import os

import asyncio

from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.mobilebackup2 import Mobilebackup2Service

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")


async def main():
    ld = await create_using_usbmux(serial=UDID)
    try:
        svc = Mobilebackup2Service(ld)
        print("service object created")
        try:
            enc = await svc.get_will_encrypt()
            print("will_encrypt:", enc)
        except Exception as e:
            print("get_will_encrypt ERR", type(e).__name__, e)
        try:
            n = await svc.version_exchange()
            print("version_exchange:", n)
        except Exception as e:
            print("version_exchange ERR", type(e).__name__, e)
        try:
            await svc._restore_close()
        except Exception:
            pass
    except Exception as e:
        print("start ERR", type(e).__name__, e)


asyncio.run(main())
