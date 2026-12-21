"""Exhaustive StartService matrix over the USB hello session, 24B156.

The earlier 8-service list was built from guessed names and missed the real
preboard name. This pass tests the real names seen in the RSD sweep, the
ios-26-activation-research #02/H2 list, and the usual lockdown services.
Read-only: each service is opened and closed without sending a frame.

    python lab/tools/ld_startservice_matrix.py
"""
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
    # known-good baseline
    "com.apple.mobileactivationd",
    "com.apple.afc",
    "com.apple.mobile.heartbeat",
    "com.apple.mobile.diagnostics_relay",
    "com.apple.pcapd",
    "com.apple.syslog_relay",
    "com.apple.mobile.crashreportmover",
    "com.apple.mobile.crashreportcopymobile",
    "com.apple.mobile.notification_proxy",
    # preboard real names
    "com.apple.preboardservice_v2",
    "com.apple.mobile.preboardservice_v2",
    "com.apple.mobile.preboard",
    "com.apple.mobile.preboard.hierarchy",
    # trace / diagnostics variants
    "com.apple.os_trace_relay",
    "com.apple.mobile.os_trace_relay",
    "com.apple.iosdiagnostics.relay",
    "com.apple.mobile.diagnostics_relay.recovery",
    # the H2 claim
    "com.apple.mobile.insecure_notification_proxy",
    "com.apple.mobile.notification_proxy.secure",
    # RSD-allowed daemons
    "com.apple.mobile.mobile_image_mounter",
    "com.apple.mobile.MobileStorageMounter",
    "com.apple.mobile.file_relay",
    "com.apple.mobile.house_arrest",
    "com.apple.mobile.installation_proxy",
    "com.apple.springboardservices",
    "com.apple.mobile.MCInstall",
    "com.apple.misagent",
    "com.apple.mobilesync",
    "com.apple.mobile.sync_data_class",
    "com.apple.mobilebackup2",
    "com.apple.mobile.wireless_lockdown",
    "com.apple.mobile.obliteration",
    "com.apple.mobile.software_update",
    "com.apple.mobile.software_update_services",
    "com.apple.mobile.MCUUpdater",
    "com.apple.mobile.accessibility",
    "com.apple.mobile.language",
    "com.apple.mobile.international",
    "com.apple.mobile.gestalt",
    "com.apple.mobile.screenshotr",
    "com.apple.mobile.webinspector",
    "com.apple.mobile.debugserver",
    "com.apple.mobile.instruments.remoteserver",
    "com.apple.mobile.dtdeveloper",
    "com.apple.mobile.tunnel1",
    "com.apple.mobile.tunnel2",
    "com.apple.mobile.tunnel3",
    # setup / buddy
    "com.apple.Setup",
    "com.apple.setupd",
    "com.apple.mobile.PurpleBuddy",
    "com.apple.mobile.setup",
    "com.apple.mobile.setupassistant",
    "com.apple.mobile.purplebuddy",
]


async def main() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB", autopair=False)
    ok: list[str] = []
    rows = []
    try:
        for name in SERVICES:
            entry = {"service": name}
            try:
                async with await ld.start_lockdown_service(name):
                    entry["verdict"] = "OK"
                    ok.append(name)
                    print(f"  OFFERED  {name}", flush=True)
            except Exception as e:  # noqa: BLE001
                entry["verdict"] = type(e).__name__
                entry["error"] = str(e)[:200]
                print(f"  no       {name:<52} {entry['verdict']}", flush=True)
            rows.append(entry)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        out = C.SNAPSHOTS / f"ld-startservice-matrix-{time.strftime('%Y%m%d-%H%M%S')}.json"
        out.write_text(json.dumps({"udid": UDID, "rows": rows, "offered": ok}, indent=2),
                       encoding="utf-8")
        print(f"== offered {len(ok)} of {len(SERVICES)} -> {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
