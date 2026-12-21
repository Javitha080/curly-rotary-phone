"""Enumerate lockdownd's offered services by brute-force StartService.

pymobiledevice3 has no ListServices, and the raw `{'Request':'ListServices'}`
envelope times out on this device.  Every candidate is attempted in turn; a
service that starts is offered, anything else is not.  Read-only: we open the
connection and close it without sending a single protocol frame.

Evidence: lab/snapshots/svc-enum-<stamp>.json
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

CANDIDATES = [
    # --- core / activation ---
    "com.apple.mobile.activation",
    "com.apple.mobile.lockdown.remote.auto_capture",
    "com.apple.mobile.lockdown",
    "com.apple.mobile.diagnostics_relay",
    "com.apple.mobile.diagnostics",
    "com.apple.mobile.file_relay",
    "com.apple.mobile.house_arrest",
    "com.apple.mobile.installation_proxy",
    "com.apple.mobile.backup_proxy2",
    "com.apple.mobile.mobilebackup2",
    "com.apple.mobile.mobile_sync",
    "com.apple.mobile.notification_proxy",
    "com.apple.mobile.gestalt",
    "com.apple.mobile.MCUUpdater",
    "com.apple.mobile.software_update_services",
    "com.apple.mobile.software_update",
    "com.apple.mobile.nfrtime",
    "com.apple.mobile.language",
    "com.apple.mobile.international",
    "com.apple.mobile.accessibility",
    "com.apple.mobile.tunnel1",
    "com.apple.mobile.tunnel2",
    "com.apple.mobile.tunnel3",
    "com.apple.mobile.debug_image",
    "com.apple.mobile.diagnostics_relay.recovery",
    # --- UI / springboard ---
    "com.apple.springboard",
    "com.apple.springboard.services",
    "com.apple.springboardservices",
    "com.apple.springboard.appswitcher",
    "com.apple.springboard.wallpaper",
    "com.apple.springboard.mimic",
    "com.apple.UIKit.app",
    "com.apple.mobile.screenshotr",
    "com.apple.mobile.screenshot",
    "com.apple.mobile.webinspector",
    "com.apple.mobile.instruments.remoteserver",
    "com.apple.instruments.remoteserver",
    "com.apple.instruments.remoteserver.DVTSecureSocketProxy",
    # --- setup / buddy ---
    "com.apple.Setup",
    "com.apple.setupd",
    "com.apple.mobile.PurpleBuddy",
    "com.apple.mobile.setup",
    "com.apple.assistive",
    # --- misc seen on modern iOS ---
    "com.apple.mobile.afc",
    "com.apple.mobile.afc2",
    "com.apple.mobile.crashreportcopy",
    "com.apple.mobile.crashreportcopymobile",
    "com.apple.mobile.data_manager",
    "com.apple.mobile.data_migration",
    "com.apple.mobile.storage_mounter",
    "com.apple.mobile.storage_mounter_bridge",
    "com.apple.mobile.iproxy",
    "com.apple.mobile.ota",
    "com.apple.mobile.ota.relay",
    "com.apple.mobile.obliteration",
    "com.apple.mobile.preboard",
    "com.apple.mobile.preboard.hierarchy",
    "com.apple.mobile.termination",
    "com.apple.mobile.keybag",
    "com.apple.mobile.keychain",
    "com.apple.mobile.trustd",
    "com.apple.mobile.utility",
    "com.apple.mobile.wireless_lockdown",
    "com.apple.mobile.nfc",
    "com.apple.mobile.bluetooth",
    "com.apple.mobile.telephony",
    "com.apple.mobile.baseband",
    "com.apple.mobile.device_service",
    "com.apple.mobile.user_manager",
    "com.apple.mobile.usermanagerd",
    "com.apple.mobile.credential",
    "com.apple.mobile.purplebuddy",
    "com.apple.mobile.setupassistant",
    "com.apple.mobile.ios_setup",
    "com.apple.mobile.enhanced_log",
    "com.apple.mobile.log",
    "com.apple.mobile.trace",
    "com.apple.mobile.os_trace_relay",
    "com.apple.os_trace_relay",
    "com.apple.mobile.syslog_relay",
    "com.apple.mobile.hangtracer",
    "com.apple.mobile.dsym",
    "com.apple.mobile.dt",
    "com.apple.mobile.dtdeveloper",
    "com.apple.mobile.dtdeveloper.DVTSecureSocketProxy",
    "com.apple.mobile.dtdeveloper.remote",
    "com.apple.mobile.debugserver",
    "com.apple.debugserver",
    "com.apple.mobilesecure_debug",
    "com.apple.mobile.app_state",
    "com.apple.mobile.application_state",
    "com.apple.mobile.icon_state",
    "com.apple.mobile.iTunes_sync",
    "com.apple.mobile.iTunes",
    "com.apple.mobile.MCU",
    "com.apple.mobile.MCUUpdater",
    "com.apple.mobile.MCUService",
    "com.apple.mobile.WirelessLockdown",
    "com.apple.mobile.wireless_lockdown.pair",
    "com.apple.mobile.lockdown_pair",
    "com.apple.mobile.lockdown.remote",
    "com.apple.mobile.lockdown.remote.escalation",
    "com.apple.mobile.lockdown.remote.automation",
    "com.apple.mobile.lockdown.remote.auto_capture",
    "com.apple.mobile.lockdown.remote.admin",
    "com.apple.mobile.lockdown.remote.diagnostics",
    "com.apple.mobile.lockdown.remote.erase",
    "com.apple.mobile.lockdown.remote.device",
    "com.apple.mobile.lockdown.remote.ota",
    "com.apple.mobile.lockdown.remote.wireless",
    "com.apple.mobile.lockdown.remote.battery",
    "com.apple.mobile.lockdown.remote.sleep",
    "com.apple.mobile.lockdown.remote.power",
    "com.apple.mobile.lockdown.remote.reboot",
    "com.apple.mobile.lockdown.remote.restart",
    "com.apple.mobile.lockdown.remote.shutdown",
    "com.apple.mobile.lockdown.remote.syslog",
    "com.apple.mobile.lockdown.remote.crash",
    "com.apple.mobile.lockdown.remote.trace",
    "com.apple.mobile.lockdown.remote.install",
    "com.apple.mobile.lockdown.remote.uninstall",
    "com.apple.mobile.lockdown.remote.launch",
    "com.apple.mobile.lockdown.remote.terminate",
    "com.apple.mobile.lockdown.remote.screenshot",
    "com.apple.mobile.lockdown.remote.springboard",
    "com.apple.mobile.lockdown.remote.accessibility",
    "com.apple.mobile.lockdown.remote.language",
    "com.apple.mobile.lockdown.remote.locale",
    "com.apple.mobile.lockdown.remote.timezone",
    "com.apple.mobile.lockdown.remote.date",
    "com.apple.mobile.lockdown.remote.keyboard",
    "com.apple.mobile.lockdown.remote.font",
    "com.apple.mobile.lockdown.remote.wallpaper",
    "com.apple.mobile.lockdown.remote.notification",
    "com.apple.mobile.lockdown.remote.sim",
    "com.apple.mobile.lockdown.remote.telephony",
    "com.apple.mobile.lockdown.remote.bluetooth",
    "com.apple.mobile.lockdown.remote.wifi",
    "com.apple.mobile.lockdown.remote.network",
    "com.apple.mobile.lockdown.remote.vpn",
    "com.apple.mobile.lockdown.remote.proxy",
    "com.apple.mobile.lockdown.remote.tunnel",
]


async def try_start(ld, name: str) -> tuple[str, str]:
    try:
        resp = await asyncio.wait_for(ld.get_service_connection_attributes(name), timeout=6)
        if isinstance(resp, dict) and resp.get("Error"):
            return name, f"ERR:{resp['Error']}"
        return name, f"OK port={resp.get('Port')} ssl={resp.get('EnableServiceSSL')}"
    except asyncio.TimeoutError:
        return name, "ERR:timeout"
    except Exception as exc:  # noqa: BLE001
        return name, f"ERR:{type(exc).__name__}:{str(exc)[:70]}"


async def amain() -> int:
    C.ensure_dirs()
    ev: dict = {"udid": UDID, "tried": len(CANDIDATES)}
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    offered: dict[str, str] = {}
    try:
        # Sequential: one lockdown client, one request at a time.  Concurrent
        # requests would interleave plist frames on the shared connection.
        allres: dict[str, str] = {}
        for n in CANDIDATES:
            name, res = await try_start(ld, n)
            allres[name] = res
            if res.startswith("OK"):
                offered[name] = res
                print(f"  OFFERED  {name:<52} {res}")
            else:
                print(f"  no       {name:<52} {res}")
        ev["offered"] = offered
        ev["all"] = allres
        print(f"\n== {len(offered)} offered of {len(CANDIDATES)} tried ==")
        for k in sorted(offered):
            print("   ", k)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"svc-enum-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        print("\nsaved", p)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(amain()))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
