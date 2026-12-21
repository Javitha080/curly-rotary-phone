"""Second-pass lockdownd service enumeration with corrected service names.

The first pass used guessed names (`com.apple.mobile.activation`,
`com.apple.mobile.afc`) and reported false negatives.  pymobiledevice3's own
SERVICE_NAME constants are the ground truth: `com.apple.mobileactivationd`,
`com.apple.afc`.  This pass tries the corrected set plus the remaining
candidates.

Evidence: lab/snapshots/svc-enum2-<stamp>.json
"""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import sys
import time
import traceback

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")  # iPhone 12, A14 -- pin, 2nd phone can hijack

CAND = [
    # corrected names
    "com.apple.mobileactivationd",
    "com.apple.afc",
    "com.apple.afc2",
    "com.apple.mobilebackup2",
    "com.apple.mobile.backup_proxy2",
    "com.apple.mobile.file_relay",
    "com.apple.mobile.crashreportcopymobile",
    "com.apple.mobile.crashreportmover",
    "com.apple.mobile.MCUUpdater",
    "com.apple.mobile.software_update_services",
    "com.apple.mobile.preboard",
    "com.apple.mobile.obliteration",
    "com.apple.mobile.wireless_lockdown",
    "com.apple.mobile.ota_relay",
    "com.apple.mobile.mobile_sync",
    "com.apple.mobile.instruments.remoteserver",
    "com.apple.mobile.dtdeveloper",
    "com.apple.mobile.debugserver",
    "com.apple.mobile.gestalt",
    "com.apple.mobile.nfrtime",
    "com.apple.mobile.language",
    "com.apple.mobile.international",
    "com.apple.mobile.accessibility",
    "com.apple.mobile.tunnel1",
    "com.apple.mobile.screenshotr",
    "com.apple.springboard.services",
    "com.apple.mobile.installation_proxy",
    "com.apple.mobile.house_arrest",
    "com.apple.mobile.mobilebackup2",
    "com.apple.mobile.software_update",
    "com.apple.mobile.MCU",
    "com.apple.mobile.wireless_lockdown.pair",
    "com.apple.mobile.diagnostics_relay.recovery",
    "com.apple.mobile.log",
    "com.apple.mobile.trace",
    # known-good from pass 1 (control group)
    "com.apple.syslog_relay",
    "com.apple.os_trace_relay",
    "com.apple.mobile.notification_proxy",
    "com.apple.mobile.diagnostics_relay",
]


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ok: dict[str, str] = {}
    try:
        for n in CAND:
            try:
                async with await ld.start_lockdown_service(n):
                    ok[n] = "OK"
                    print(f"  OFFERED  {n}", flush=True)
            except Exception as exc:  # noqa: BLE001
                print(f"  no       {n:<50} {type(exc).__name__}", flush=True)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"svc-enum2-{C.stamp()}.json"
        p.write_text(json.dumps(ok, indent=1), encoding="utf-8")
        print(f"== offered {len(ok)} of {len(CAND)} -> {p}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(amain()))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
