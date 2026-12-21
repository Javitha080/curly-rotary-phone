"""Fingerprint the three unknown new channels: PurpleReverseProxy Conn/Ctrl
and internal CoreDeviceProxy.

Neither has a pymobiledevice3 wrapper, and lockdownd's binary carries no
command vocabulary for them (only the launchd table entries).  The standard
Apple lockdown pattern is a plist command channel that answers unknown
commands with an error -- often naming the valid set.  So: connect, send a
ladder of probes (Version/Ping/Status/ListCommands, service-plausible
commands, then a deliberate unknown), and record every reply verbatim.

Conn vs Ctrl: Ctrl should speak plist; Conn may be a raw byte relay that
answers nothing -- silence on Conn after Ctrl probes is itself the finding.

Read-only commands only (no proxy-open, no stashbag, no writes).  iosdiagnostics
relay gets one retry -- its earlier failure was usbmux rejecting Connect,
which can be a transient daemon start.

Runs while lab/logs/fingerprint.log captures; crashes are useful evidence.

Evidence: lab/snapshots/fingerprint-<stamp>.json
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

TARGETS = [
    "com.apple.PurpleReverseProxy.Ctrl",
    "com.apple.PurpleReverseProxy.Conn",
    "com.apple.internal.devicecompute.CoreDeviceProxy",
    "com.apple.iosdiagnostics.relay",  # retry
]

# generic ladder first, then service-specific guesses
GENERIC = [
    {"Command": "Version"},
    {"Request": "Version"},
    {"Command": "Ping"},
    {"Command": "Status"},
    {"Command": "ListCommands"},
    {"Command": "Help"},
    {"Command": "Xe0nNoSuchCommand"},
]
SPECIFIC = {
    "com.apple.PurpleReverseProxy.Ctrl": [
        {"Command": "StartProxy"},
        {"Command": "OpenChannel", "Name": "xe0n"},
        {"Command": "Listen"},
        {"Command": "Info"},
    ],
    "com.apple.PurpleReverseProxy.Conn": [
        {"Command": "Connect"},
        {"Command": "Info"},
    ],
    "com.apple.internal.devicecompute.CoreDeviceProxy": [
        {"Command": "Info"},
        {"Command": "Proxy", "Host": "127.0.0.1", "Port": 1},
        {"Command": "ListDevices"},
    ],
    "com.apple.iosdiagnostics.relay": [
        {"Command": "Info"},
        {"Command": "StartSession"},
    ],
}


def log(m: str) -> None:
    print(f"[{time.strftime('%H:%M:%S')}] {m}", flush=True)


async def probe_one(ld, name: str) -> dict:
    rec: dict = {"probes": []}
    try:
        svc = await asyncio.wait_for(ld.start_lockdown_service(name), timeout=12)
    except Exception as exc:  # noqa: BLE001
        rec["connect"] = f"{type(exc).__name__}: {exc}"
        log(f"{name}: CONNECT FAIL {rec['connect'][:120]}")
        return rec
    rec["connect"] = "ok"
    log(f"{name}: connected")
    try:
        msgs = GENERIC + SPECIFIC.get(name, [])
        for msg in msgs:
            entry = {"send": msg}
            try:
                await asyncio.wait_for(svc.send_plist(msg), timeout=5)
            except Exception as exc:  # noqa: BLE001
                entry["send_err"] = f"{type(exc).__name__}: {exc}"
                rec["probes"].append(entry)
                log(f"  send {msg} -> {entry['send_err'][:90]}")
                break
            # one reply, generous but bounded; silence is a result
            try:
                reply = await asyncio.wait_for(svc.recv_plist(), timeout=3.0)
                entry["reply"] = reply
                log(f"  {msg} -> {str(reply)[:220]}")
            except asyncio.TimeoutError:
                entry["reply"] = "<no reply in 3s>"
                log(f"  {msg} -> <silence>")
            except Exception as exc:  # noqa: BLE001
                entry["reply_err"] = f"{type(exc).__name__}: {exc}"
                log(f"  {msg} -> {entry['reply_err'][:120]}")
            rec["probes"].append(entry)
    finally:
        try:
            await asyncio.wait_for(svc.close(), timeout=5)
        except Exception:  # noqa: BLE001
            pass
    return rec


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ev: dict = {}
    try:
        for name in TARGETS:
            ev[name] = await probe_one(ld, name)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"fingerprint-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        log(f"saved {p}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(asyncio.wait_for(amain(), timeout=300)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
