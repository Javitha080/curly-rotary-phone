"""posttrust_probe.py - what the Trust click unlocked.

1. pair-record inspection (~/.pymobiledevice3/<udid>.plist: HostID present?)
2. USB baseline: ActivationState
3. NETWORK lockdown to 192.168.8.102:62078 (pre-Trust: GetProhibited)
   - GetValue ActivationState + a couple of keys
   - StartService com.apple.mobileactivationd over network
4. AFC over USB: listdir / and stat a known path (pre-Trust reads were dead)

Non-destructive: read-only operations, no SetValue, no Handle.
Evidence: lab/logs/posttrust-<stamp>.jsonl
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import sys
import traceback

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import _common as C  # noqa: E402

PINNED = "00008101-001A20C201FA001E"
NET_HOST = "192.168.8.102"
NET_PORT = 62078

log_path = C.log_file("posttrust", "jsonl")
logf = open(log_path, "a", encoding="utf-8")


def rec(stage, **kw):
    C.append_jsonl(logf, {"stage": stage, **kw})
    print(f"[{stage}] {json.dumps(kw, default=str)[:400]}")


async def main():
    # 1. pair record
    pr_path = pathlib.Path.home() / ".pymobiledevice3" / f"{PINNED}.plist"
    try:
        pr = plistlib.load(open(pr_path, "rb"))
        rec("pair_record", keys=sorted(pr.keys()),
            host_id=str(pr.get("HostID", ""))[:8] + "...",
            system_buid=str(pr.get("SystemBUID", ""))[:8] + "...")
    except Exception as e:
        rec("pair_record", error=f"{type(e).__name__}: {e}")

    from pymobiledevice3.lockdown import create_using_usbmux, create_using_tcp

    # 2. USB baseline
    ld = await create_using_usbmux(serial=PINNED, connection_type="USB")
    for k in ("ActivationState", "ActivationStateAcknowledged", "DeviceName"):
        try:
            rec("usb_getvalue", key=k, value=await ld.get_value(k))
        except Exception as e:
            rec("usb_getvalue", key=k, error=f"{type(e).__name__}: {e}")

    # 3. network lockdown (skip if device off Wi-Fi)
    import subprocess
    reachable = subprocess.run(
        ["ping", "-n", "1", "-w", "1000", NET_HOST],
        capture_output=True).returncode == 0
    if not reachable:
        rec("net_connect", error=f"{NET_HOST} unreachable - device off Wi-Fi")
    else:
        try:
            nld = await create_using_tcp(NET_HOST, NET_PORT)
            rec("net_connect", ok=True, type=type(nld).__name__)
            for k in ("ActivationState", "DeviceName", "ProductVersion"):
                try:
                    rec("net_getvalue", key=k, value=await nld.get_value(k))
                except Exception as e:
                    rec("net_getvalue", key=k, error=f"{type(e).__name__}: {e}")
            for sname in ("com.apple.mobileactivationd", "com.apple.afc"):
                try:
                    svc = await nld.start_lockdown_service(sname)
                    rec("net_startservice", service=sname, ok=True,
                        type=type(svc).__name__)
                    if hasattr(svc, "close"):
                        svc.close()
                except Exception as e:
                    rec("net_startservice", service=sname,
                        error=f"{type(e).__name__}: {e}")
        except Exception as e:
            rec("net_connect", error=f"{type(e).__name__}: {e}")

    # 4. AFC over USB
    try:
        from pymobiledevice3.services.afc import AfcService
        try:
            afc = AfcService(lockdown=ld)
        except TypeError:
            afc = AfcService(ld)
        for path in ("/", "/private/var/mobile/Library/mad",
                     "/private/var/mobile/Library/mad/data_ark.plist"):
            try:
                if path == "/":
                    ents = await afc.listdir(path)
                    rec("afc_listdir", path=path, count=len(ents),
                        sample=ents[:15])
                else:
                    st = await afc.stat(path)
                    rec("afc_stat", path=path,
                        size=getattr(st, "st_size", None),
                        raw=str(st)[:200])
            except Exception as e:
                rec("afc_op", path=path, error=f"{type(e).__name__}: {e}")
    except Exception as e:
        rec("afc_import", error=f"{type(e).__name__}: {e}")


try:
    asyncio.run(main())
finally:
    logf.close()
    print(f"log: {log_path}")
