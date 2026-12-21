"""Enumerate every lockdown service available on this device (read-only)."""
from __future__ import annotations

import asyncio
import json
import time
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

WANT = [
    "com.apple.syslog_relay",
    "com.apple.os_trace_relay",
    "com.apple.pcapd",
    "com.apple.crashreportcopymobile",
    "com.apple.mobile.diagnostics_relay",
    "com.apple.afc",
    "com.apple.afc2",
    "com.apple.mobile.activation",
    "com.apple.mobile.notification_proxy",
    "com.apple.mobile.heartbeat",
    "com.apple.mobile.mobile_image_mounter",
    "com.apple.mobile.MCInstall",
    "com.apple.mobile.installation_proxy",
    "com.apple.misagent",
    "com.apple.webinspector",
    "com.apple.mobile.house_arrest",
    "com.apple.mobile.backup2",
    "com.apple.mobile.mobilesoftwareupdater",
    "com.apple.mobile.file_relay",
    "com.apple.debugserver",
    "com.apple.mobile.tunnel",
    "com.apple.SpringBoard.services",
    "com.apple.mobile.iTunes_sync",
    "com.apple.mobile.data_sync",
    "com.apple.mobile.gestalt",
    "com.apple.mobile.language",
    "com.apple.mobile.locale",
    "com.apple.mobile.user_preferences",
    "com.apple.mobile.credential_manager",
    "com.apple.mobile.keychain",
    "com.apple.mobile.obliteration",
    "com.apple.mobile.software_update_services",
    "com.apple.mobile.app_data",
    "com.apple.mobile.thinning",
    "com.apple.mobile.NRD",
    "com.apple.mobile.Demand",
]


async def main() -> int:
    d = await create_using_usbmux()
    res: dict = {"ts": time.strftime("%Y%m%d-%H%M%S"), "services": {}}

    # full advertised list if the API exposes it
    for attr in ("all_services", "services"):
        v = getattr(d, attr, None)
        if v is not None:
            try:
                if asyncio.iscoroutine(v):
                    v = await v
                res["advertised"] = sorted(v) if not isinstance(v, dict) else sorted(v.keys())
                print(f"advertised ({len(res['advertised'])}):")
                for s in res["advertised"]:
                    print("   ", s)
            except Exception as e:  # noqa: BLE001
                print(f"{attr} ERR {type(e).__name__}: {e}")

    print("\n== StartService probes ==")
    for name in WANT:
        try:
            attrs = await d.get_service_connection_attributes(name)
            res["services"][name] = {"ok": True, "attrs": attrs}
            print(f"  OK   {name}  -> {attrs}")
        except Exception as e:  # noqa: BLE001
            msg = str(e)
            res["services"][name] = f"NO: {type(e).__name__}: {msg[:160]}"
            print(f"  NO   {name}  ({type(e).__name__}: {msg[:110]})")

    p = Path("lab/snapshots") / f"service-inventory-{res['ts']}.json"
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(res, indent=2), encoding="utf-8")
    print(f"\nwrote {p}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
