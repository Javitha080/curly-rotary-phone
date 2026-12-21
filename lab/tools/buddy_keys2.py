"""Probe the buddy keys lockdownd itself names, plus the capitalized domain.

lockdownd's string table contains, verbatim:

    com.apple.PurpleBuddy                 (capitalized -- distinct domain?)
    com.apple.purplebuddy
    com.apple.purplebuddy.SetupStateChanged
    com.apple.purplebuddy.backup_state
    SetupDone
    SetupState
    SetupFinishedAllSteps
    FirstPurpleBuddyCompletion
    iTunesSetupComplete
    /private/var/mobile/Library/Preferences/com.apple.purplebuddy.plist

buddy_keys.py probed SetupDone (real, False) and SetupFinishedAllSteps (absent)
but never SetupState / FirstPurpleBuddyCompletion / iTunesSetupComplete /
backup_state, and never the capitalized domain.  A fake key is carried along as
the control: it must raise MissingValueError everywhere.

Read-only.  Evidence: lab/snapshots/buddy-keys2-<stamp>.json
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

DOMAINS = [
    "com.apple.purplebuddy",
    "com.apple.PurpleBuddy",
    "com.apple.springboard",
    "com.apple.Setup",
    "com.apple.mobile.buddy",
]

KEYS = [
    "FakeKey999NoSuchKey",          # control -- must raise everywhere
    "SetupDone",                    # known real, False
    "SetupState",
    "SetupFinishedAllSteps",
    "FirstPurpleBuddyCompletion",
    "iTunesSetupComplete",
    "backup_state",
    "BackupState",
    "BuddyComplete",
    "BuddyState",
    "SetupWizardDone",
    "LastSetupStep",
    "SetupStep",
    "SetupInProgress",
    "IsInBuddy",
    "InBuddy",
    "BuddyRunning",
]


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    out: dict = {}
    try:
        for dom in DOMAINS:
            got: dict[str, str] = {}
            out[dom] = got
            print(f"\n== {dom} ==", flush=True)
            for k in KEYS:
                try:
                    v = await ld.get_value(key=k, domain=dom)
                    got[k] = repr(v)
                    print(f"   REAL  {k:<30} = {str(v)[:90]}", flush=True)
                except Exception as exc:  # noqa: BLE001
                    got[k] = f"<{type(exc).__name__}>"
            real = [k for k, v in got.items() if not v.startswith("<")]
            print(f"   -> {len(real)} real: {real}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"buddy-keys2-{C.stamp()}.json"
        p.write_text(json.dumps(out, indent=2, default=str, sort_keys=True),
                     encoding="utf-8")
        print("\nsaved", p)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(amain()))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
