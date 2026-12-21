"""Reboot the device via diagnostics_relay (Request: Restart).

Read-only with respect to user data: no state is written; the device boots
back to the same Hello/Unactivated state (pairing record persists).
Run AFTER boot_capture.py is already streaming.
"""
from __future__ import annotations

import os

import asyncio
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.diagnostics import DiagnosticsService  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")


async def amain() -> int:
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    try:
        # sanity: confirm identity before rebooting anything
        udid = await ld.get_value(key="UniqueDeviceID")
        assert udid == UDID, f"wrong device: {udid}"
        print(f"[*] target {udid} -- issuing Restart")
        svc = DiagnosticsService(ld)
        try:
            await asyncio.wait_for(svc.restart(), timeout=10)
            print("[*] Restart sent")
        except Exception as e:  # noqa: BLE001
            # connection drop on reboot is expected
            print(f"[*] restart call ended: {type(e).__name__}: {e}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(amain()))
