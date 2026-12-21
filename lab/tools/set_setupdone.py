"""Flip com.apple.purplebuddy / SetupDone and verify read-back.

`SetupDone` is the single real key found across five buddy/setup domains
(control-verified: a fake key raises MissingValueError everywhere else, this
one returns False).  Everything observed so far keys off it:

  wifid    -[WiFiUserInteractionMonitor isSetupCompleted] -> "Setup is not"
  dasd     Requires Buddy Complete Policy                 -> buddyComplete = 0
  SpringBoard  SBDashBoardSetupController                 -> locks Camera,
             ControlCenter, TodayCenter, QuickActionButtons (the flashlight)

The original value is recorded so this can be reverted.  Read-back is asserted,
not assumed: a silent no-op from lockdownd is the expected failure mode.

Evidence: lab/snapshots/setupdone-<stamp>.json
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
DOMAIN = "com.apple.purplebuddy"
KEY = "SetupDone"
WANT = True  # change to False to revert


async def get(ld) -> object:
    return await ld.get_value(key=KEY, domain=DOMAIN)


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ev: dict = {"domain": DOMAIN, "key": KEY, "want": WANT}
    try:
        before = await get(ld)
        ev["before"] = before
        print(f"before : {before!r}")

        try:
            await ld.set_value(WANT, DOMAIN, KEY)
            ev["set_response"] = "accepted"
            print("set    : request accepted")
        except Exception as exc:  # noqa: BLE001
            ev["set_response"] = f"{type(exc).__name__}: {exc}"
            print(f"set    : REJECTED {type(exc).__name__}: {exc}")
            return 1

        await asyncio.sleep(1.0)
        after = await get(ld)
        ev["after"] = after
        print(f"after  : {after!r}")

        ev["verified"] = (after == WANT)
        print(f"verified: {after == WANT}")

        # second read after a pause -- catches a value that only sticks briefly
        await asyncio.sleep(3.0)
        after2 = await get(ld)
        ev["after_late"] = after2
        print(f"after+3s: {after2!r}  verified={after2 == WANT}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"setupdone-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        print("saved", p)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(amain()))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
