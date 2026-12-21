"""Record exact StartService verdicts on the unactivated lockdown plane (read-only)."""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import sys
import time

from pymobiledevice3.lockdown import create_using_usbmux

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")

SERVICES = [
    "com.apple.mobilebackup",
    "com.apple.mobilebackup2",
    "com.apple.mobile.house_arrest",
    "com.apple.mobile.installation_proxy",
    "com.apple.springboardservices",
    "com.apple.mobile.MCInstall",
    "com.apple.misagent",
    "com.apple.mobile.sync_data_class",
    "com.apple.mobilesync",
    "com.apple.mobile.notification_proxy",
    "com.apple.afc",
]


async def main() -> None:
    ld = await create_using_usbmux(serial=UDID)
    rows = []
    for name in SERVICES:
        entry = {"service": name}
        try:
            attr = await ld.get_service_connection_attributes(name)
            entry["verdict"] = "OK"
            entry["port"] = attr.get("Port")
            entry["enable"] = attr.get("EnableServiceForCompatibility")
        except Exception as e:  # noqa: BLE001
            entry["verdict"] = type(e).__name__
            entry["error"] = str(e)
        rows.append(entry)
        print(f"{entry['verdict']:<28} {name} {entry.get('error', '')}")
    out = pathlib.Path("lab/snapshots") / f"ld-services-{time.strftime('%Y%m%d-%H%M%S')}.json"
    out.write_text(json.dumps({"udid": ld.udid, "rows": rows}, indent=2), encoding="utf-8")
    print("saved", out)


asyncio.run(main())
