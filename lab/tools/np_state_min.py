"""Minimal GetNotificationState test over the classic notification proxy.

Answers one question: does the classic `com.apple.mobile.notification_proxy`
daemon implement `GetNotificationState`, or is that RSD-only?

pymobiledevice3 only binds notify_get_state to RemoteNotificationProxyService,
but that is a Python-side choice -- the wire message is a plain plist and the
daemon may still answer it on the classic service.

If it answers for `com.apple.springboard.lockstate` (documented as
system-published), we can read the 64-bit state of any Darwin notification over
USB, which is the missing read half of the buddy/setup gate.

Read-only.  Evidence: lab/snapshots/np-state-min-<stamp>.json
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
from pymobiledevice3.services.notification_proxy import NotificationProxyService  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")  # iPhone 12, A14 -- pin, 2nd phone can hijack

NAMES = [
    "com.apple.springboard.lockstate",           # control, system-published
    "com.apple.purplebuddy.SetupStateChanged",   # lockdownd carries this
    "com.apple.purplebuddy.backup_state",
    "com.apple.purplebuddy",
    "com.apple.springboard.buddycomplete",
    "com.apple.springboard.setupcomplete",
]


def log(msg: str) -> None:
    print(f"[{time.strftime('%H:%M:%S')}] {msg}", flush=True)


async def get_state(svc, name: str, budget: float = 4.0) -> dict:
    try:
        await asyncio.wait_for(
            svc.send_plist({"Command": "GetNotificationState", "Name": name}),
            timeout=4.0)
    except Exception as exc:  # noqa: BLE001
        return {"result": f"send-fail {type(exc).__name__}: {exc}"}

    deadline = time.monotonic() + budget
    while time.monotonic() < deadline:
        remaining = max(0.2, deadline - time.monotonic())
        try:
            msg = await asyncio.wait_for(svc.recv_plist(), timeout=remaining)
        except asyncio.TimeoutError:
            break
        except Exception as exc:  # noqa: BLE001
            return {"result": f"recv-fail {type(exc).__name__}: {exc}"}
        cmd = msg.get("Command")
        if cmd == "RelayNotificationState" and msg.get("Name") == name:
            return {"result": "ok", "status": msg.get("Status", 0),
                    "state": msg.get("State")}
        log(f"  (interleaved: {cmd} name={msg.get('Name')!r})")
    return {"result": "no-reply"}


async def amain() -> int:
    C.ensure_dirs()
    out: dict = {}
    log("connecting usbmux")
    ld = await asyncio.wait_for(
        create_using_usbmux(serial=UDID, connection_type="USB"), timeout=30)
    log("connected")
    try:
        async with NotificationProxyService(ld, insecure=False, timeout=4) as np:
            log(f"service up: {np.service_name if hasattr(np, 'service_name') else 'np'}")
            for n in NAMES:
                r = await get_state(np.service, n)
                out[n] = r
                if r.get("result") == "ok":
                    log(f"  {n:<44} state={r['state']} status={r['status']}")
                else:
                    log(f"  {n:<44} {r['result']}")
    finally:
        try:
            await asyncio.wait_for(ld.close(), timeout=8)
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"np-state-min-{C.stamp()}.json"
        p.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
        log(f"saved {p}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(asyncio.wait_for(amain(), timeout=180)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
