"""StartService verdicts for the preboard service names on the USB hello plane."""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import time

from pymobiledevice3.lockdown import create_using_usbmux

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
SERVICES = [
    "com.apple.preboardservice_v2",
    "com.apple.preboardservice_v2.shim.remote",
    "com.apple.mobile.preboard",
    "com.apple.mobile.preboard.hierarchy",
]


async def main() -> None:
    ld = await create_using_usbmux(serial=UDID, autopair=False)
    rows = []
    for name in SERVICES:
        entry = {"service": name}
        try:
            attr = await ld.get_service_connection_attributes(name)
            entry["verdict"] = "OK"
            entry["port"] = attr.get("Port")
        except Exception as e:  # noqa: BLE001
            entry["verdict"] = type(e).__name__
            entry["error"] = str(e)
        rows.append(entry)
        print(f"{entry['verdict']:<28} {name} {entry.get('error', '')}")
    out = pathlib.Path("lab/snapshots") / f"ld-preboard-{time.strftime('%Y%m%d-%H%M%S')}.json"
    out.write_text(json.dumps({"udid": ld.udid, "rows": rows}, indent=2), encoding="utf-8")
    print("saved", out)


asyncio.run(main())
