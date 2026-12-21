"""Read MobileGestalt through com.apple.mobile.diagnostics_relay.

This is the one read primitive on the device we have never exercised.  It
answers, from the device itself rather than from any static analysis:

  * is there a setup/buddy/activation key, and what does it currently say?
  * does the relay return the whole gestalt table when no keys are named?

Evidence: lab/snapshots/mg-<stamp>.json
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
from pymobiledevice3.services.diagnostics import DiagnosticsService  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")  # iPhone 12, A14 -- pin, 2nd phone can hijack

INTEREST = (
    "setup", "buddy", "activ", "brick", "unactiv", "hello", "onboard",
    "lock", "passcode", "password", "encrypt", "state", "complete",
)


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ev: dict = {}
    try:
        svc = DiagnosticsService(ld)

        # 1. no keys named -> whatever the relay is willing to dump whole
        print("== MobileGestalt (all keys) ==", flush=True)
        try:
            full = await svc.mobilegestalt()
            ev["all_count"] = len(full)
            print(f"   returned {len(full)} keys")
        except Exception as exc:  # noqa: BLE001
            ev["all_err"] = f"{type(exc).__name__}: {exc}"
            full = {}
            print(f"   ERR {type(exc).__name__}: {exc}")

        # 2. targeted keys, whether or not the bulk dump worked
        want = [
            "SetupDone", "BuddyComplete", "ActivationState", "IsActivated",
            "DeviceBrickState", "IsUnactivated", "ActivationRandomness",
            "PasswordProtected", "WillEncrypt", "IsWiFiOnlyDevice",
            "RegionInfo", "ProductType", "ProductVersion", "BuildVersion",
            "UniqueDeviceID", "SerialNumber", "DeviceColor", "HardwareModel",
            "IsManaged", "IsSupervised", "IsDeviceLocatorServiceEnabled",
            "IsFindMyDeviceEnabled", "CloudConfiguration", "ConfigURL",
            "ProxyHost", "IsMDMManaged", "Supervised", "IsPWNed",
        ]
        print("\n== MobileGestalt (targeted) ==", flush=True)
        try:
            part = await svc.mobilegestalt(want)
            ev["targeted"] = part
            for k in sorted(part):
                print(f"   {k:<42} {str(part[k])[:90]}")
        except Exception as exc:  # noqa: BLE001
            ev["targeted_err"] = f"{type(exc).__name__}: {exc}"
            print(f"   ERR {type(exc).__name__}: {exc}")

        # 3. whatever the bulk dump gave us, surface the interesting subset
        hits = {
            k: v for k, v in full.items()
            if any(s in k.lower() for s in INTEREST)
        }
        ev["interesting"] = hits
        print(f"\n== {len(hits)} interesting keys from bulk dump ==")
        for k in sorted(hits):
            print(f"   {k:<46} {str(hits[k])[:90]}")

        # 4. device diagnostics info -- the relay's own view of state
        print("\n== diagnostics info(All) ==", flush=True)
        try:
            info = await svc.info("All")
            ev["diag_info"] = info
            print(f"   {json.dumps(info, default=str)[:600]}")
        except Exception as exc:  # noqa: BLE001
            ev["diag_info_err"] = f"{type(exc).__name__}: {exc}"
            print(f"   ERR {type(exc).__name__}: {exc}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"mg-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        print("\nsaved", p)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(amain()))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
