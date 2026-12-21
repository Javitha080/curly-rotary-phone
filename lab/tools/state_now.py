"""Read-only: current activation state + whether any app-install surface exists."""
from __future__ import annotations

import os

import asyncio

from pymobiledevice3.lockdown import create_using_usbmux

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
SERVICES = [
    "com.apple.mobile.installation_proxy",
    "com.apple.springboardservices",
    "com.apple.mobile.house_arrest",
    "com.apple.preboardservice_v2",
]


async def main() -> None:
    ld = await create_using_usbmux(serial=UDID, autopair=False)
    for key in ("ProductVersion", "BuildVersion", "ActivationState", "BrickState"):
        try:
            print(f"{key:<18} = {await ld.get_value(key=key)}")
        except Exception as e:  # noqa: BLE001
            print(f"{key:<18} ERR {type(e).__name__}: {e}")
    for name in SERVICES:
        try:
            conn = await ld.start_lockdown_service(name)
            print(f"SERVICE OK   {name}")
            await conn.close()
        except Exception as e:  # noqa: BLE001
            print(f"SERVICE NO   {name}  ({type(e).__name__})")
    await ld.close()


asyncio.run(main())
