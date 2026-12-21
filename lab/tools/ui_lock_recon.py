"""UI-lock recon on 24B156: snapshot activation UI state + UI service surface.

Read-only: GetValue + StartService attribute probes + one screenshot attempt if
com.apple.mobile.screenshotr is advertised. Never calls a state-changing command.

    python lab/tools/ui_lock_recon.py
"""
from __future__ import annotations

import os

import argparse
import asyncio
import json
import pathlib
import sys
import warnings

warnings.filterwarnings("ignore")

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")

# UI / presentation / escape-relevant lockdown services.
SERVICES = [
    "com.apple.mobile.screenshotr",
    "com.apple.syslog_relay",
    "com.apple.os_trace_relay",
    "com.apple.springboard.debugapplications",
    "com.apple.SpringBoard.services",
    "com.apple.mobile.installation_proxy",
    "com.apple.mobile.MCInstall",
    "com.apple.mobile.notification_proxy",
    "com.apple.mobile.diagnostics_relay",
    "com.apple.mobile.heartbeat",
    "com.apple.mobile.house_arrest",
    "com.apple.mobile.iTunes",
    "com.apple.mobile.data_sync",
    "com.apple.mobile.backup2",
    "com.apple.mobile.keybagd",
    "com.apple.mobile.activation",
    "com.apple.crashreportcopymobile",
    "com.apple.afc",
    "com.apple.webinspector",
    "com.apple.mobile.gestalt",
    "com.apple.accessibility.axserver",
    "com.apple.Accessibility",
    "com.apple.accessibility",
    "com.apple.mobile.software_update_services",
    "com.apple.mobile.language",
]

FIELDS = [
    "ProductType", "ProductVersion", "BuildVersion", "ActivationState",
    "BrickState", "PasswordProtected", "ActivationStateAcknowledged",
    "SIMStatus", "SIMTrayStatus", "RegionCode", "BasebandStatus",
    "UniqueDeviceID", "SerialNumber",
]


async def probe_service(ld, name: str, timeout: float = 6.0) -> dict:
    try:
        attrs = await asyncio.wait_for(ld.get_service_connection_attributes(name), timeout)
        safe = {k: (v.hex() if isinstance(v, bytes) else v) for k, v in attrs.items()}
        return {"ok": True, "attrs": safe}
    except asyncio.TimeoutError:
        return {"ok": False, "err": "TimeoutError"}
    except Exception as e:  # noqa: BLE001
        return {"ok": False, "err": f"{type(e).__name__}: {e}"[:200]}


async def try_screenshot(ld, outdir: pathlib.Path) -> dict:
    """Handshake com.apple.screenshotr through a plain StartService connection."""
    try:
        attr = await asyncio.wait_for(
            ld.get_service_connection_attributes("com.apple.mobile.screenshotr"), 6.0
        )
        port = attr["Port"]
        conn = await ld.create_service_connection(port)
    except Exception as e:  # noqa: BLE001
        return {"ok": False, "stage": "start", "err": f"{type(e).__name__}: {e}"[:200]}

    try:
        hello = await asyncio.wait_for(conn.recv_plist(), 6.0)
        if not (isinstance(hello, (list, tuple)) and hello and hello[0] == "DLMessageVersionExchange"):
            return {"ok": False, "stage": "hello", "resp": repr(hello)[:200]}
        major = hello[1] if len(hello) > 1 else 1
        await conn.send_plist(["DLMessageVersionExchange", "DLVersionsOk", major])
        ready = await asyncio.wait_for(conn.recv_plist(), 6.0)
        if not (isinstance(ready, (list, tuple)) and ready and ready[0] == "DLMessageDeviceReady"):
            return {"ok": False, "stage": "ready", "resp": repr(ready)[:200]}
        await conn.send_plist(["DLMessageProcessMessage", {"MessageType": "ScreenShotRequest"}])
        reply = await asyncio.wait_for(conn.recv_plist(), 10.0)
        if not (isinstance(reply, (list, tuple)) and len(reply) == 2):
            return {"ok": False, "stage": "reply", "resp": repr(reply)[:200]}
        msg = reply[1] if isinstance(reply[1], dict) else {}
        if msg.get("MessageType") != "ScreenShotReply":
            return {"ok": False, "stage": "reply-type", "resp": repr(msg)[:200]}
        data = msg.get("ScreenShotData")
        if not isinstance(data, (bytes, bytearray)):
            return {"ok": False, "stage": "data", "err": f"type={type(data).__name__}"}
        p = outdir / f"ui-screen-{C.stamp()}.png"
        p.write_bytes(bytes(data))
        return {"ok": True, "path": str(p), "bytes": len(data)}
    except Exception as e:  # noqa: BLE001
        return {"ok": False, "stage": "io", "err": f"{type(e).__name__}: {e}"[:200]}
    finally:
        try:
            await conn.close()
        except Exception:  # noqa: BLE001
            pass


async def run(args) -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    res: dict = {"ts": C.now_iso(), "udid": UDID, "services": {}, "screenshot": None}
    ld = await create_using_usbmux(serial=UDID, pair_timeout=30)
    try:
        res["paired"] = bool(ld.paired)
        info = await ld.get_value()
        clean = {k: (v.hex() if isinstance(v, bytes) else v) for k, v in info.items()}
        res["info"] = clean
        print(f"[*] {res['ts']}  paired={res['paired']}")
        for key in FIELDS:
            if key in clean:
                print(f"    {key:<34} {clean[key]!r}")

        # Activation-relevant domains via GetValue (read-only).
        for domain, keys in {
            "com.apple.mobileactivationd": ["ActivationState", "BrickState"],
            "com.apple.Accessibility": ["AssistiveTouchEnabledByiTunes", "VoiceOverTouchEnabledByiTunes"],
            "com.apple.mobile.wireless_lockdown": ["EnableWifiConnections"],
            "com.apple.security.mac.amfi": ["DeveloperModeStatus"],
        }.items():
            for key in keys:
                try:
                    v = await asyncio.wait_for(ld.get_value(domain=domain, key=key), 5.0)
                    res[f"getvalue:{domain}:{key}"] = repr(v)[:120]
                    print(f"    {domain}::{key:<28} {v!r}")
                except Exception as e:  # noqa: BLE001
                    res[f"getvalue:{domain}:{key}"] = f"ERR {type(e).__name__}: {e}"[:120]

        print("\n== service probes ==")
        for name in SERVICES:
            r = await probe_service(ld, name)
            res["services"][name] = r
            if r["ok"]:
                print(f"  OK   {name:<45} {r['attrs']}")
            else:
                print(f"  NO   {name:<45} {r['err']}")

        if res["services"].get("com.apple.mobile.screenshotr", {}).get("ok"):
            print("\n[*] attempting screenshotr capture...")
            res["screenshot"] = await try_screenshot(ld, C.CAPTURES)
            print(f"    {res['screenshot']}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    out = C.SNAPSHOTS / f"ui-lock-recon-{C.stamp()}.json"
    out.write_text(json.dumps(res, indent=2, default=str, ensure_ascii=False), encoding="utf-8")
    print(f"\n[*] wrote {out}")
    return 0


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="UI-lock recon (24B156)")
    args = ap.parse_args()
    return asyncio.run(run(args))


if __name__ == "__main__":
    raise SystemExit(main())
