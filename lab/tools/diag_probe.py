"""Diagnostics relay capability sweep: NVRAM and activation-relevant gestalt keys.

Sends each candidate request name and reports Success/Failure/UnknownRequest.
Read-only: no SetNVRAM, no state changes. Then asks MobileGestalt for
NVRAMDictionary and activation-relevant keys.

Evidence: lab/snapshots/diag-probe-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.diagnostics import DiagnosticsService  # noqa: E402

REQUESTS = ["All", "NVRAM", "GetNVRAM", "NVRAMDictionary", "GasGauge", "WiFi", "Battery",
            "IORegistry", "MobileGestalt", "GetAll", "ActivationState", "BrickState"]
GESTALT = ["NVRAMDictionary", "ActivationState", "BrickState", "ActivationLockStatus",
           "HasActivationLock", "SerialNumber", "UniqueDeviceID", "ProductType",
           "BuildVersion", "ProductVersion", "DeviceClass", "UniqueChipID",
           "InternationalMobileEquipmentIdentity", "MobileEquipmentIdentifier",
           "BasebandSerialNumber", "BasebandChipId", "FMiPAccountExists"]


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux()
    snap: dict = {"started": C.now_iso(), "requests": [], "gestalt": None}
    try:
        async with DiagnosticsService(ld) as diag:
            for name in REQUESTS:
                try:
                    res = await diag.action(name)
                    row = {"request": name, "status": "ok",
                           "keys": sorted(res) if isinstance(res, dict) else type(res).__name__,
                           "preview": json.dumps(res, default=str)[:600] if res is not None else None}
                except Exception as exc:  # noqa: BLE001
                    row = {"request": name, "status": "error",
                           "error": f"{type(exc).__name__}: {exc}"}
                snap["requests"].append(row)
                print(f"  {name:<18} {row['status']:<6} {str(row.get('error') or row.get('keys'))[:100]}")
            try:
                g = await diag.mobilegestalt(GESTALT)
                snap["gestalt"] = g
                print("gestalt keys:", sorted(g))
                for k, v in g.items():
                    print(f"   {k:<42} {str(v)[:160]}")
            except Exception as exc:  # noqa: BLE001
                snap["gestalt"] = f"{type(exc).__name__}: {exc}"
                print("gestalt error:", snap["gestalt"])
    finally:
        await ld.close()
    path = C.SNAPSHOTS / f"diag-probe-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
