"""Read-only probe of lockdownd's domain whitelist.

lockdownd gates both GetValue and SetValue behind a per-domain allow list, so a
*read* is enough to learn which domains are reachable -- no state is changed.

For each candidate domain we ask for one plausible key.  The error text
distinguishes three outcomes:

  MissingValueError   domain is known and allowed; key simply absent  -> WRITABLE
  (any other)         domain rejected / not found                      -> not allowed

Evidence: lab/snapshots/domains-<stamp>.json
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

# (domain, first key to try)
CANDIDATES = [
    ("com.apple.Accessibility", "AssistiveTouchEnabledByiTunes"),
    ("com.apple.international", "AppleLanguages"),
    ("com.apple.mobile.iTunes", "TrackIDEnabled"),
    ("com.apple.mobile.iTunesHAC", "HardwareVolumeLimit"),
    ("com.apple.purplebuddy", "SetupDone"),
    ("com.apple.mobile.buddy", "SetupDone"),
    ("com.apple.Setup", "SetupDone"),
    ("com.apple.springboard", "LockscreenAppGradientsDisabled"),
    ("com.apple.mobile.lockdown", "DeviceName"),
    ("com.apple.mobileactivationd", "ActivationState"),
    ("com.apple.mobile.backup", "BackupDomain"),
    ("com.apple.mobile.software_update", "SDKVersion"),
    ("com.apple.mobile.installation_proxy", "BundleID"),
    ("com.apple.mobile.diagnostics_relay", "Status"),
    ("com.apple.mobile.MCU", "MCUVersion"),
    ("com.apple.mobile.wireless_lockdown", "EnableWiFiDebugging"),
    ("com.apple.mobile.obliteration", "ObliterationClass"),
    ("com.apple.mobile.certificate", "Certificate"),
    ("com.apple.mobile.debug", "Enabled"),
    ("com.apple.mobile.language", "AppleLanguages"),
    ("com.apple.mobile.locale", "AppleLocale"),
    ("com.apple.mobile.timezone", "TimeZone"),
    ("com.apple.mobile.keychain", "AccessGroup"),
    ("com.apple.mobile.trustd", "Trust"),
    ("com.apple.mobile.afc", "FileSharingEnabled"),
    ("com.apple.mobile.house_arrest", "HouseArrest"),
    ("com.apple.mobile.file_relay", "FileRelay"),
    ("com.apple.mobile.notification_proxy", "BundleID"),
    ("com.apple.mobile.user_manager", "UserID"),
    ("com.apple.mobile.ota", "OTADevice"),
    ("com.apple.mobile.preboard", "Preboard"),
    ("com.apple.mobile.tunnel1", "Tunnel"),
    ("com.apple.mobile.screenshotr", "Screenshot"),
    ("com.apple.springboard.services", "IconState"),
    ("com.apple.mobile.gestalt", "ProductType"),
    ("com.apple.mobile.MCUUpdater", "MCUUpdater"),
    ("com.apple.mobile.software_update_services", "Update"),
    ("com.apple.mobile.nfrtime", "NFRTime"),
    ("com.apple.mobile.accessibility", "VoiceOver"),
    ("com.apple.mobile.international", "AppleLanguages"),
]


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    results: dict[str, str] = {}
    try:
        for domain, key in CANDIDATES:
            try:
                v = await ld.get_value(key=key, domain=domain)
                results[domain] = f"OK {key}={v!r}"
                print(f"  OK       {domain:<42} {key} = {str(v)[:60]}", flush=True)
            except Exception as exc:  # noqa: BLE001
                cls = type(exc).__name__
                results[domain] = f"{cls}: {str(exc)[:120]}"
                mark = "ALLOWED" if cls == "MissingValueError" else "rejected"
                print(f"  {mark:<8} {domain:<42} {cls}: {str(exc)[:70]}", flush=True)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"domains-{C.stamp()}.json"
        p.write_text(json.dumps(results, indent=2, default=str), encoding="utf-8")
        allowed = [d for d, r in results.items() if r.startswith("MissingValueError")]
        print(f"\n== {len(allowed)} allowed domains of {len(CANDIDATES)} ==")
        for d in allowed:
            print("   ", d)
        print("saved", p)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(amain()))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
