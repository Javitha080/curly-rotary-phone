"""Post-Trust measurement: pairing state, service surface, AFC root, Setup domain reads.

Read-only. Run after the user accepts "Trust This Computer".

    $env:DEVICE_UDID = "..."
    python lab/tools/trust_probe.py
"""
from __future__ import annotations

import asyncio
import json
import os
import pathlib
import sys
import time
import warnings

warnings.filterwarnings("ignore")

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.afc import AfcService  # noqa: E402

UDID = os.environ.get("DEVICE_UDID")

CANDIDATES = [
    "com.apple.mobileactivationd", "com.apple.afc", "com.apple.mobile.heartbeat",
    "com.apple.mobile.diagnostics_relay", "com.apple.pcapd",
    "com.apple.syslog_relay", "com.apple.mobile.notification_proxy",
    "com.apple.mobile.insecure_notification_proxy", "com.apple.os_trace_relay",
    "com.apple.mobile.mobile_image_mounter", "com.apple.preboardservice_v2",
    "com.apple.crashreportmover", "com.apple.crashreportcopymobile",
    "com.apple.mobile.installation_proxy", "com.apple.springboardservices",
    "com.apple.mobile.house_arrest", "com.apple.streaming_zip_conduit",
    "com.apple.atc", "com.apple.airtraffic",
    "com.apple.coremedia.mediaplaybackd.bytestream.xpc",
    "com.apple.mobile.file_relay", "com.apple.mobilesync",
    "com.apple.mobile.sync_data_class", "com.apple.mobilebackup2",
    "com.apple.mobile.software_update",
]

DOMAINS = ["com.apple.purplebuddy", "com.apple.purplebuddy.internal",
           "com.apple.purplebuddy.notbackedup"]
KEYS = ["SetupDone", "SetupState", "Language", "Locale", "GuessedCountry",
        "DebugRestoreStateFile", "showiCloudRestoreOnLaunch",
        "setupMigratorVersion"]


async def main() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, autopair=False)
    report: dict = {"ts": C.now_iso(), "paired": bool(ld.paired), "identity": {},
                    "services": [], "afc_root": [], "domain_reads": {}}
    for key in ("ProductType", "ProductVersion", "BuildVersion",
                "ActivationState", "BrickState"):
        report["identity"][key] = await ld.get_value(key=key)
    print("[*] identity:", report["identity"], "paired:", report["paired"])

    for name in CANDIDATES:
        try:
            svc = await asyncio.wait_for(ld.start_lockdown_service(name), 8)
            report["services"].append({"name": name, "ok": True})
            try:
                await asyncio.wait_for(svc.close(), 3)
            except Exception:  # noqa: BLE001
                pass
        except Exception as exc:  # noqa: BLE001
            report["services"].append({"name": name, "ok": False,
                                       "error": f"{type(exc).__name__}: {exc}"[:160]})
    ok = sum(1 for r in report["services"] if r["ok"])
    print(f"[*] services: {ok}/{len(report['services'])}")

    try:
        afc = AfcService(ld)
        await afc.connect()
        report["afc_root"] = await afc.listdir("/")
        print("[*] afc root:", report["afc_root"][:10])
        await afc.close()
    except Exception as exc:  # noqa: BLE001
        report["afc_root_error"] = f"{type(exc).__name__}: {exc}"[:200]

    for domain in DOMAINS:
        bucket = {}
        for key in KEYS:
            try:
                value = await ld.get_value(domain=domain, key=key)
                bucket[key] = value if not isinstance(value, bytes) else f"<{len(value)} bytes>"
            except Exception as exc:  # noqa: BLE001
                bucket[key] = f"ERR {type(exc).__name__}: {exc}"[:120]
        report["domain_reads"][domain] = bucket
    print("[*] domain reads:")
    for domain, bucket in report["domain_reads"].items():
        print(f"    {domain}: {json.dumps(bucket)[:400]}")
    await ld.close()

    out = C.SNAPSHOTS / f"trust-{time.strftime('%Y%m%d-%H%M%S')}.json"
    out.write_text(json.dumps(report, indent=2, default=str), encoding="utf-8")
    print("[*] wrote", out)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
