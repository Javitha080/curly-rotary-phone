"""Restart the phone through diagnostics_relay, wait for lockdownd to return,
and report the new BootSessionID. The point is the Wi-Fi rejoin: the captive
assessor runs on join and should hit the poisoned gateway / local portal.
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.diagnostics import DiagnosticsService  # noqa: E402


async def amain() -> int:
    C.ensure_dirs()
    snap: dict = {"started": C.now_iso()}
    try:
        ld = await create_using_usbmux()
        snap["udid"] = ld.udid
        snap["boot_before"] = await ld.get_value(key="BootSessionID")
        snap["state_before"] = await ld.get_value(key="ActivationState")
        print(f"[*] before: boot={snap['boot_before']} state={snap['state_before']}")
        try:
            async with DiagnosticsService(ld) as diag:
                await asyncio.wait_for(diag.restart(), timeout=8)
        except Exception as exc:  # noqa: BLE001 - expected as the device drops
            snap["restart_exc"] = f"{type(exc).__name__}: {exc}"
            print(f"[*] restart: {snap['restart_exc']}")
        try:
            await ld.close()
        except Exception:
            pass
        t0 = time.time()
        deadline = t0 + 240
        back = None
        while time.time() < deadline:
            await asyncio.sleep(5)
            try:
                ld2 = await asyncio.wait_for(create_using_usbmux(), timeout=20)
            except Exception:
                continue
            try:
                boot = await asyncio.wait_for(ld2.get_value(key="BootSessionID"), timeout=15)
            except Exception:
                boot = None
            if boot and boot != snap["boot_before"]:
                back = ld2
                snap["boot_after"] = boot
                break
            try:
                await ld2.close()
            except Exception:
                pass
        snap["return_s"] = round(time.time() - t0, 1)
        if back is None:
            snap["error"] = "device did not return with a new BootSessionID"
            print("[!] no return")
        else:
            snap["state_after"] = await back.get_value(key="ActivationState")
            print(f"[*] back after {snap['return_s']}s: boot={snap['boot_after']} state={snap['state_after']}")
            await back.close()
    finally:
        out = C.SNAPSHOTS / f"reboot-{C.stamp()}.json"
        out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
        print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
