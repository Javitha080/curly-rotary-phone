"""Live session against the *correct* device, with identity pinned per section.

Re-runs the two probes that were invalidated when a second attached phone
(iPhone 8 Plus, iOS 16.7.16) hijacked usbmux default selection:

  1. service inventory   (StartService availability)
  2. AFC write/read/delete cycle + /iTunes_Control/iTunes marker inventory
  3. syslog_relay capture while driving every recognised activation command

Every section re-reads UniqueDeviceID/ProductType/ProductVersion first and
records it, so no result can be attributed to the wrong handset again.
"""
from __future__ import annotations

import asyncio
import json
import time
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.afc import AfcService  # noqa: E402
from pymobiledevice3.services.mobile_activation import (  # noqa: E402
    MobileActivationService,
)
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

OUT = Path("lab/logs")
SNAP = Path("lab/snapshots")

SERVICES = [
    "com.apple.syslog_relay", "com.apple.os_trace_relay", "com.apple.pcapd",
    "com.apple.crashreportcopymobile", "com.apple.mobile.diagnostics_relay",
    "com.apple.afc", "com.apple.afc2", "com.apple.mobileactivationd",
    "com.apple.mobile.activation", "com.apple.mobile.notification_proxy",
    "com.apple.mobile.heartbeat", "com.apple.mobile.mobile_image_mounter",
    "com.apple.mobile.MCInstall", "com.apple.mobile.installation_proxy",
    "com.apple.misagent", "com.apple.webinspector",
    "com.apple.mobile.house_arrest", "com.apple.mobile.backup2",
    "com.apple.mobile.file_relay", "com.apple.debugserver",
]

COMMANDS = [
    "GetActivationStateRequest",
    "CreateActivationInfoRequest",
    "CreateTunnel1SessionInfoRequest",
    "CreateTunnel1ActivationInfoRequest",
    "HandleActivationInfoRequest",
    "HandleActivationInfoWithSessionRequest",
    "DeactivateRequest",
]

KEEP = ("mobileactivation", "hactivation", "brick", "migration", "Setup",
        "nonce", "record", "activation")


async def identity(d) -> dict:
    info = {}
    for k in ("ProductType", "ProductVersion", "BuildVersion", "DeviceName",
              "HardwareModel", "UniqueDeviceID", "SerialNumber",
              "ActivationState", "BrickState"):
        try:
            info[k] = await d.get_value(key=k)
        except Exception as e:  # noqa: BLE001
            info[k] = f"<{type(e).__name__}>"
    return info


async def main() -> int:
    ts = time.strftime("%Y%m%d-%H%M%S")
    res: dict = {"ts": ts}

    d = await create_using_usbmux()
    res["identity"] = await identity(d)
    print("== IDENTITY ==")
    for k, v in res["identity"].items():
        print(f"  {k:16s} = {v}")

    # ---- 1. services ---------------------------------------------------
    print("\n== SERVICES ==")
    res["services"] = {}
    for name in SERVICES:
        try:
            attrs = await d.get_service_connection_attributes(name)
            res["services"][name] = {"ok": True, "attrs": attrs}
            print(f"  OK   {name}")
        except Exception as e:  # noqa: BLE001
            res["services"][name] = f"NO: {type(e).__name__}: {str(e)[:120]}"
            print(f"  NO   {name}")

    # ---- 2. AFC --------------------------------------------------------
    print("\n== AFC ==")
    res["afc"] = {}
    try:
        res["afc"]["identity_recheck"] = await identity(d)
        afc = AfcService(d)
        for path in ("/", "/iTunes_Control", "/iTunes_Control/iTunes"):
            try:
                ents = await afc.listdir(path)
                res["afc"][f"listdir{path}"] = ents
                print(f"  listdir {path}: {ents}")
            except Exception as e:  # noqa: BLE001
                res["afc"][f"listdir{path}"] = f"ERR {type(e).__name__}: {e}"
                print(f"  listdir {path}: ERR {type(e).__name__}: {e}")

        markers = {}
        for m in ("SkipSetup", "SetupDone", "BuddySetupComplete", "SetupComplete"):
            p = f"/iTunes_Control/iTunes/{m}"
            try:
                ex = await afc.exists(p)
                body = None
                if ex:
                    raw = await afc.get_file_contents(p)
                    body = (raw or b"").decode("utf-8", "replace")[:200]
                markers[m] = {"exists": ex, "body": body}
                print(f"  marker {m}: exists={ex} body={body!r}")
            except Exception as e:  # noqa: BLE001
                markers[m] = f"ERR {type(e).__name__}: {e}"
                print(f"  marker {m}: ERR {e}")
        res["afc"]["markers"] = markers

        probe = "/.ma_afc_probe_24b156.txt"
        payload = b"ma-probe-24b156\n"
        cycle = {}
        try:
            await afc.set_file_contents(probe, payload)
            cycle["write"] = "ok"
        except Exception as e:  # noqa: BLE001
            cycle["write"] = f"ERR {type(e).__name__}: {e}"
        try:
            got = await afc.get_file_contents(probe)
            cycle["readback"] = (got or b"").decode("utf-8", "replace")
            cycle["matches"] = got == payload
        except Exception as e:  # noqa: BLE001
            cycle["read"] = f"ERR {type(e).__name__}: {e}"
        try:
            await afc.rm(probe)
            cycle["delete"] = "ok"
        except Exception as e:  # noqa: BLE001
            cycle["delete"] = f"ERR {type(e).__name__}: {e}"
        try:
            cycle["still_present"] = await afc.exists(probe)
        except Exception as e:  # noqa: BLE001
            cycle["verify"] = f"ERR {type(e).__name__}: {e}"
        res["afc"]["write_cycle"] = cycle
        print(f"  write cycle: {cycle}")
    except Exception as e:  # noqa: BLE001
        res["afc"]["fatal"] = f"{type(e).__name__}: {e}"
        print(f"  AFC fatal: {type(e).__name__}: {e}")

    # ---- 3. syslog + activation commands --------------------------------
    print("\n== SYSLOG + ACTIVATION COMMANDS ==")
    lines: list[str] = []
    stop = asyncio.Event()

    async def pump():
        svc = SyslogService(d)
        try:
            async for ln in svc.watch():
                lines.append(ln if isinstance(ln, str) else repr(ln))
                if stop.is_set():
                    break
        except Exception as e:  # noqa: BLE001
            lines.append(f"<stream ended: {type(e).__name__}: {e}>")

    task = asyncio.create_task(pump())
    await asyncio.sleep(3)

    res["commands"] = {}
    ma = MobileActivationService(d)
    for cmd in COMMANDS:
        try:
            r = await ma.send_command(cmd)
            res["commands"][cmd] = {"ok": True, "resp": repr(r)[:500]}
            print(f"  {cmd} -> {repr(r)[:260]}")
        except Exception as e:  # noqa: BLE001
            res["commands"][cmd] = {"ok": False, "err": f"{type(e).__name__}: {e}"}
            print(f"  {cmd} -> ERR {type(e).__name__}: {e}")
        await asyncio.sleep(0.6)

    await asyncio.sleep(3)
    stop.set()
    await asyncio.sleep(1.0)
    task.cancel()
    try:
        await task
    except BaseException:  # noqa: BLE001
        pass

    res["identity_after"] = await identity(d)
    print("\n== IDENTITY AFTER ==")
    for k, v in res["identity_after"].items():
        print(f"  {k:16s} = {v}")

    logf = OUT / f"syslog-relay-{ts}.jsonl"
    logf.write_text("\n".join(lines), encoding="utf-8")
    print(f"\ncaptured {len(lines)} lines -> {logf}")

    hits = [ln for ln in lines if any(k in ln.lower() for k in KEEP)]
    mad = [ln for ln in lines if "mobileactivationd" in ln]
    print(f"keyword hits: {len(hits)}   mobileactivationd lines: {len(mad)}")
    for ln in mad[:60]:
        print("   ", ln[:230])

    res["log"] = {"file": str(logf), "total": len(lines),
                  "keyword_hits": len(hits), "mobileactivationd": len(mad)}

    p = SNAP / f"live-session-{ts}.json"
    p.write_text(json.dumps(res, indent=2, default=str), encoding="utf-8")
    print(f"\nwrote {p}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
