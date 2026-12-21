"""StartService probe for the mobilebackup names Activate.c actually uses.

Activate.c calls:

    lockdownd_start_service(lockdownd, "com.apple.mobilebackup", &port)

Our two enumeration passes never sent that exact string -- pass 1 sent
com.apple.mobile.backup_proxy2 / com.apple.mobile.mobilebackup2 /
com.apple.mobile.mobile_sync, all rejected.  This tries the legacy v1 name and
its close variants, because a live backup service is the one channel that can
write HomeDomain/Library/Preferences/com.apple.purplebuddy.plist, which is
exactly where SetupDone lives.

Read-only with respect to device state: StartService either yields a port or
an InvalidServiceError; nothing is written.

Evidence: lab/snapshots/svc-backup-<stamp>.json
"""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import sys
import traceback

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")  # iPhone 12, A14 -- pin, 2nd phone can hijack

CANDIDATES = [
    # exact string from Activate.c line 224
    "com.apple.mobilebackup",
    # legacy / v2 spellings
    "com.apple.mobilebackup2",
    "com.apple.mobile.backup",
    "com.apple.mobile.backup2",
    "com.apple.mobile.backup_proxy",
    "com.apple.mobile.backup_proxy2",
    "com.apple.mobile.mobilebackup",
    "com.apple.mobile.mobilebackup2",
    "com.apple.mobilebackup_proxy",
    # restore-side names
    "com.apple.mobile.restore",
    "com.apple.mobile.obilebackup",
    "com.apple.mobile.data_sync",
]


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    out: dict = {"tried": {}, "offered": {}}
    try:
        for name in CANDIDATES:
            try:
                async with await asyncio.wait_for(
                        ld.start_lockdown_service(name), timeout=12) as svc:
                    port = getattr(svc, "port", None) or getattr(svc, "server_port",
                                                                 None) or "live"
                rec = f"OK port={port}"
                out["offered"][name] = rec
            except Exception as exc:  # noqa: BLE001
                rec = f"ERR:{type(exc).__name__}:{exc}"
            out["tried"][name] = rec
            mark = "  <== OFFERED" if name in out["offered"] else ""
            print(f"  {name:<40} {rec[:110]}{mark}", flush=True)

        print(f"\ntried {len(out['tried'])}, offered {len(out['offered'])}: "
              f"{list(out['offered'])}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"svc-backup-{C.stamp()}.json"
        p.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
        print("saved", p)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(amain()))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
