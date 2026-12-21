"""Second pass: corrected crashreport names and notification-proxy variants."""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
SERVICES = [
    "com.apple.crashreportmover",
    "com.apple.crashreportcopymobile",
    "com.apple.mobile.crashreportmover",
    "com.apple.mobile.crashreportcopymobile",
    "com.apple.mobile.insecure_notification_proxy",
    "com.apple.mobile.notification_proxy",
    "com.apple.mobile.notification_proxy2",
    "com.apple.os_trace_relay",
    "com.apple.mobile.os_trace_relay",
    "com.apple.preboardservice_v2",
    "com.apple.mobile.mobile_image_mounter",
    "com.apple.mobile.mobile_image_mounter.shim.remote",
    "com.apple.mobile.diagnostics_relay",
    "com.apple.mobile.heartbeat",
]


async def main() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB", autopair=False)
    rows = []
    offered = []
    try:
        for name in SERVICES:
            entry = {"service": name}
            try:
                async with await ld.start_lockdown_service(name):
                    entry["verdict"] = "OK"
                    offered.append(name)
                    print(f"  OFFERED  {name}", flush=True)
            except Exception as e:  # noqa: BLE001
                entry["verdict"] = type(e).__name__
                entry["error"] = str(e)[:200]
                print(f"  no       {name:<56} {entry['verdict']}", flush=True)
            rows.append(entry)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        out = C.SNAPSHOTS / f"ld-startservice-extra-{time.strftime('%Y%m%d-%H%M%S')}.json"
        out.write_text(json.dumps({"udid": UDID, "rows": rows, "offered": offered}, indent=2),
                       encoding="utf-8")
        print(f"== offered {len(offered)} of {len(SERVICES)} -> {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
