"""Raw GetNotificationState over the CLASSIC notification proxy.

pymobiledevice3 only binds notify_get_state to RemoteNotificationProxyService
(RSD tunnel, unavailable here).  But the command itself is just a plist on the
wire:

    -> {"Command": "GetNotificationState", "Name": <name>}
    <- {"Command": "RelayNotificationState", "Name": ..., "State": ..., "Status": ...}

Nothing in the classic service's *class* says the daemon rejects it -- only
that the Python wrapper never sends it.  If the daemon answers, we can read the
64-bit state of any Darwin notification over USB, which is the missing half of
the buddy/setup gate: lockdownd names

    com.apple.purplebuddy.SetupStateChanged
    com.apple.purplebuddy.backup_state

and a state we can read is also a state we can set with SetNotificationState.

A control name (com.apple.springboard.lockstate, documented as system-published)
separates "command unsupported" from "name has no state".

Read-only.  Evidence: lab/snapshots/np-state-<stamp>.json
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
from pymobiledevice3.services.notification_proxy import NotificationProxyService  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")  # iPhone 12, A14 -- pin, 2nd phone can hijack

NAMES = [
    # control -- documented system-published state
    "com.apple.springboard.lockstate",
    # names lockdownd itself carries
    "com.apple.purplebuddy.SetupStateChanged",
    "com.apple.purplebuddy.backup_state",
    "com.apple.purplebuddy",
    "com.apple.PurpleBuddy",
    # plausible buddy/setup state names
    "com.apple.springboard.buddycomplete",
    "com.apple.springboard.setupcomplete",
    "com.apple.springboard.buddy",
    "com.apple.setup.buddycomplete",
    "com.apple.purplebuddy.SetupDone",
    "com.apple.mobile.buddycomplete",
    # other well-known published states, as extra controls
    "com.apple.springboard.lockstate.complete",
    "com.apple.system.clock_set",
    "com.apple.language.changed",
]


async def get_state(np: NotificationProxyService, name: str) -> dict:
    svc = np.service
    try:
        await svc.send_plist({"Command": "GetNotificationState", "Name": name})
    except Exception as exc:  # noqa: BLE001
        return {"result": f"send-fail {type(exc).__name__}: {exc}"}
    # the daemon may interleave relays; look for our reply
    for _ in range(6):
        try:
            msg = await asyncio.wait_for(svc.recv_plist(), 6.0)
        except asyncio.TimeoutError:
            return {"result": "timeout"}
        except Exception as exc:  # noqa: BLE001
            return {"result": f"recv-fail {type(exc).__name__}: {exc}"}
        if msg.get("Command") == "RelayNotificationState" and msg.get("Name") == name:
            return {"result": "ok", "status": msg.get("Status", 0),
                    "state": msg.get("State")}
        # something else relayed -- record it and keep looking
    return {"result": "no-reply"}


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    out: dict = {}
    try:
        async with NotificationProxyService(ld, insecure=False, timeout=8) as np:
            for n in NAMES:
                r = await get_state(np, n)
                out[n] = r
                if r.get("result") == "ok":
                    print(f"   {n:<46} state={r['state']} status={r['status']}",
                          flush=True)
                else:
                    print(f"   {n:<46} {r['result']}", flush=True)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"np-state-{C.stamp()}.json"
        p.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
        print("saved", p)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(amain()))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
