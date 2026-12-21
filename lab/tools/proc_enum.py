"""Enumerate what is alive on the activation-lock screen + which lockdown
services our escape PoCs would need.

Answers, in one run:
  1. PidList  -> every running process (apps + daemons) on the Hello/lock screen
  2. StartService probes for the services the surveyed escapes depend on:
       airlift        -> streaming_zip, atc/AirTraffic, afc
       hotd0g         -> (on-device XPC; needs siriactionsd running -> check pid)
       kamui/bad_query-> (on-device app; containermanagerd pid)
       install path   -> installation_proxy, house_arrest
  3. AirTraffic/Books daemons, FileProvider, Shortcuts daemons by pid

Evidence: lab/snapshots/proc-enum-<stamp>.json
"""
from __future__ import annotations

import os

import asyncio
import datetime as dt
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.os_trace import OsTraceService  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")

# services the escape repos need, grouped by which PoC they unblock
SERVICE_PROBES = {
    "airlift": [
        "com.apple.streaming_zip_conduit",
        "com.apple.atc",
        "com.apple.mobile.airtraffic",
        "com.apple.airtraffic",
        "com.apple.afc",
    ],
    "install": [
        "com.apple.mobile.installation_proxy",
        "com.apple.mobile.house_arrest",
    ],
    "general": [
        "com.apple.mobile.notification_proxy",
        "com.apple.mobile.insecure_notification_proxy",
        "com.apple.mobile.file_relay",
        "com.apple.mobile.afc2",
        "com.apple.mobile.house_arrest",
        "com.apple.mobile.backup_proxy",
        "com.apple.mobile.mobile_image_mounter",
        "com.apple.mobile.preboard",
        "com.apple.mobile.preboard2",
        "com.apple.mobile.diagnostics_relay",
        "com.apple.mobile.gestalt",
        "com.apple.mobile.lockdown_commands",
        "com.apple.mobile.timer_sync",
        "com.apple.mobile.language",
        "com.apple.mobile.notification_proxy",
        "com.apple.mobile.software_updateservices_proxy",
        "com.apple.mobile.activation",
        "com.apple.mobileactivationd",
    ],
}

# process names that tell us which escape chain is live on this screen
INTERESTING = [
    # hotd0g chain
    "siriactionsd", "shortcuts", "ShortcutUI", "WFDatabase",
    # PhotosFileProvider escalation
    "PhotosFileProvider", "fileproviderd", "fileprovider",
    # kamui / bad_query
    "containermanagerd", "containermanager",
    # airlift chain
    "atc", "AirTraffic", "bookassetd", "mediaanalysisd", "medialibraryd",
    "streamingzip", "books",
    # setup screen actors
    "Setup", "buddy", "SpringBoard", "backboardd", "appleidsetupd",
    "accountsd", "AppleIDSetup", "amfid", "trustd",
    # activation
    "mobileactivationd", "lockdownd", "identityservices", "privacy",
    # pasteboard/notification coercion candidates
    "pasteboardd", "usernotificationd", "mediaserverd",
]


async def main() -> int:
    stamp = dt.datetime.now().strftime("%Y%m%d-%H%M%S")
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    report: dict = {"generated": stamp, "udid_suffix": UDID[-8:]}
    try:
        # --- 1. process list ------------------------------------------------
        pl = await OsTraceService(ld).get_pid_list()
        payload = pl.get("Payload", pl)
        procs = {
            int(pid): (m.get("ProcessName") if isinstance(m, dict) else str(m))
            for pid, m in payload.items()
        }
        report["process_count"] = len(procs)
        report["processes"] = {str(p): n for p, n in sorted(procs.items())}
        print(f"== {len(procs)} processes running")

        by_name: dict[str, list[int]] = {}
        for pid, name in procs.items():
            by_name.setdefault(str(name), []).append(pid)
        hits = {k: v for k, v in by_name.items()
                if any(i.lower() in k.lower() for i in INTERESTING)}
        report["interesting"] = {k: sorted(v) for k, v in sorted(hits.items())}
        print("== interesting processes:")
        for k, v in sorted(hits.items()):
            print(f"     {k}: {sorted(v)}")

        # --- 2. service probes ---------------------------------------------
        results: dict[str, dict] = {}
        for group, names in SERVICE_PROBES.items():
            for name in names:
                if name in results:
                    continue
                try:
                    svc = await ld.start_lockdown_service(name)
                    ok = svc is not None
                    try:
                        await svc.close()
                    except Exception:
                        pass
                    results[name] = {"offered": bool(ok), "group": group}
                    print(f"   {'OK ' if ok else '-- '} {name}")
                except Exception as exc:  # noqa: BLE001
                    results[name] = {"offered": False, "group": group,
                                     "error": f"{type(exc).__name__}: {exc}"[:160]}
                    print(f"   --  {name} ({type(exc).__name__})")
        report["services"] = results
        offered = sorted(n for n, r in results.items() if r.get("offered"))
        report["offered"] = offered
        print(f"== offered: {offered}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    out = pathlib.Path(C.SNAPSHOTS if hasattr(C, "SNAPSHOTS") else ROOT_SNAP)
    out.mkdir(parents=True, exist_ok=True)
    path = out / f"proc-enum-{stamp}.json"
    path.write_text(json.dumps(report, indent=2, sort_keys=True), encoding="utf-8")
    print(f"evidence: {path}")
    return 0


ROOT_SNAP = str(pathlib.Path(__file__).resolve().parents[1] / "snapshots")

if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
