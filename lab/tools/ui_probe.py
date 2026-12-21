"""Read-only probe of the SpringBoard / lock-screen surface over USB.

Answers three questions that decide whether a *UI-level* bypass is even the
right shape of attack:

  1. Does SpringBoard's home-screen model exist?   -> getIconState
  2. Is the device actually passcode-protected?    -> lockdown PasscodeProtected
  3. Can we see the screen at all?                 -> com.apple.mobile.screenshotr

Nothing here mutates state: every request is a read.  Screenshot needs a
developer image and is expected to fail on an unactivated device; that failure
is itself the datum.

Evidence: lab/snapshots/ui-probe-<stamp>.json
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

KEYS = [
    "ActivationState", "BrickState", "PasswordProtected", "PasscodeProtected",
    "PasswordProtected", "WillEncrypt", "ProductType", "ProductVersion",
    "BuildVersion", "DeviceColor", "UniqueDeviceID", "Paired",
    "CanActivate", "IsUIComplete", "ActivationRandomness",
]


async def amain() -> int:
    C.ensure_dirs()
    ev: dict = {"udid": UDID}
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    try:
        # ---- lockdown keys -------------------------------------------------
        vals = {}
        for k in KEYS:
            if k in vals:
                continue
            try:
                vals[k] = await ld.get_value(key=k)
            except Exception as exc:  # noqa: BLE001
                vals[k] = f"<{type(exc).__name__}: {exc}>"
        ev["lockdown"] = vals
        print("== lockdown ==")
        for k, v in vals.items():
            print(f"   {k:<24} {str(v)[:110]}")

        # ---- all keys, so we don't guess -----------------------------------
        try:
            allv = await ld.all_values
            ev["all_keys"] = sorted(allv)
            print(f"\n== {len(allv)} lockdown keys ==")
            print("  " + ", ".join(sorted(allv)))
        except Exception as exc:  # noqa: BLE001
            ev["all_keys_err"] = str(exc)

        # ---- springboard services -------------------------------------------
        print("\n== com.apple.springboardservices ==")
        try:
            async with await ld.start_lockdown_service("com.apple.springboardservices") as sb:
                res = await sb.send_recv_plist({"command": "getIconState", "formatVersion": "2"})
                ev["icon_state"] = res
                icons = res if isinstance(res, list) else res.get("list", res)
                n = 0
                if isinstance(icons, list):
                    for page in icons:
                        if isinstance(page, list):
                            n += len(page)
                print(f"   getIconState -> {type(res).__name__}, pages="
                      f"{len(icons) if isinstance(icons, list) else '?'} icons~{n}")
                print(f"   raw head: {str(res)[:400]}")

                try:
                    r2 = await sb.send_recv_plist({"command": "getInterfaceOrientation"})
                    ev["orientation"] = r2
                    print(f"   orientation -> {r2}")
                except Exception as exc:  # noqa: BLE001
                    ev["orientation_err"] = f"{type(exc).__name__}: {exc}"
                    print(f"   orientation -> ERR {type(exc).__name__}")
        except Exception as exc:  # noqa: BLE001
            ev["springboard_err"] = f"{type(exc).__name__}: {exc}"
            print(f"   ERR {type(exc).__name__}: {exc}")

        # ---- screenshot ------------------------------------------------------
        print("\n== com.apple.mobile.screenshotr ==")
        try:
            async with await ld.start_lockdown_service("com.apple.mobile.screenshotr") as sc:
                ev["screenshot_service"] = "opened"
                print("   service opened (developer image may be mounted)")
        except Exception as exc:  # noqa: BLE001
            ev["screenshot_service"] = f"{type(exc).__name__}: {exc}"
            print(f"   ERR {type(exc).__name__}: {str(exc)[:300]}")

        # ---- what services does lockdownd actually offer? ---------------------
        try:
            svcs = await ld.list_services()
            ev["services"] = sorted(svcs)
            print(f"\n== {len(svcs)} services ==")
            print("  " + ", ".join(sorted(svcs)))
        except Exception as exc:  # noqa: BLE001
            ev["services_err"] = f"{type(exc).__name__}: {exc}"
            print(f"   list_services ERR {exc}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"ui-probe-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        print("\nsaved", p)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(amain()))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
