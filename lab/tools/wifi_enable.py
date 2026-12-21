"""Read and (optionally) enable Wi-Fi lockdown connections over USB.

Uses lockdownd's wireless_lockdown domain: EnableWifiConnections. Then retries
the Wi-Fi TLS handshake. Prints exact values so the change is auditable.

Evidence: lab/snapshots/wifi-enable-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402


async def amain() -> int:
    snap: dict = {"started": C.now_iso()}
    ld = await create_using_usbmux()
    try:
        try:
            before = await ld.get_value(domain="com.apple.mobile.wireless_lockdown",
                                        key="EnableWifiConnections")
        except Exception as exc:  # noqa: BLE001
            before = f"<{type(exc).__name__}: {exc}>"
        snap["before"] = before
        print("EnableWifiConnections before:", before)
        try:
            await ld.set_value(True, domain="com.apple.mobile.wireless_lockdown",
                               key="EnableWifiConnections")
            snap["set"] = "ok"
        except Exception as exc:  # noqa: BLE001
            snap["set"] = f"{type(exc).__name__}: {exc}"
        try:
            after = await ld.get_value(domain="com.apple.mobile.wireless_lockdown",
                                       key="EnableWifiConnections")
        except Exception as exc:  # noqa: BLE001
            after = f"<{type(exc).__name__}: {exc}>"
        snap["after"] = after
        print("EnableWifiConnections after: ", after)
        try:
            snap["services_wireless"] = [s for s in sorted(await ld.get_service_list())
                                         if "wireless" in s or "wifi" in s.lower()]
        except Exception as exc:  # noqa: BLE001
            snap["services_wireless"] = f"<{type(exc).__name__}: {exc}>"
        print("wireless services:", snap["services_wireless"])
    finally:
        await ld.close()
    path = C.SNAPSHOTS / f"wifi-enable-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
