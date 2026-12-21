"""Raw StartService probe: what does lockdownd actually answer for
com.apple.amfi.lockdown (and a control that IS offered)?"""
from __future__ import annotations

import asyncio
import json

from pymobiledevice3.lockdown import create_using_usbmux

UDID = "00008101-001A20C201FA001E"

NAMES = [
    "com.apple.amfi.lockdown",
    "com.apple.mobile.mobile_image_mounter",   # control: offered
    "com.apple.mobile.installation_proxy",     # control: refused
    "com.apple.amfi.storage",                  # alternate amfi service name
    "com.apple.mobile.amfi.lockdown",
]


async def main() -> int:
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    out = {}
    for n in NAMES:
        try:
            attrs = await ld.get_service_connection_attributes(n)
            out[n] = attrs
        except Exception as e:  # noqa: BLE001
            out[n] = f"{type(e).__name__}: {e}"
    print(json.dumps(out, indent=2, default=str))
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
