"""Set + post candidate buddy/setup notification states, holding the connection.

GetNotificationState is not implemented on the classic proxy (np_state_min.py:
every name, control included, returns no-reply).  SetNotificationState is, and
pymobiledevice3 documents that the device keeps the state only while the
connection stays open.  So the write half is usable even though the read half
is not.

For each candidate name: set state=1, post, hold long enough for a consumer to
react, then set it back to 0 before moving on.  A name nobody reads changes
nothing; a name that drives the gate shows up in syslog as

    dasd  ... buddyComplete = 1
    wifid ... Setup is completed
    backboardd _appTransition entry: buddy=NO

Timestamps are printed so the capture can be correlated line-for-line.

Requires lab/logs/np-setstate.log to be capturing while this runs.

Evidence: lab/snapshots/np-setstate-<stamp>.json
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

# names lockdownd's own string table carries, first
CANDIDATES = [
    "com.apple.purplebuddy.SetupStateChanged",
    "com.apple.purplebuddy.backup_state",
    "com.apple.purplebuddy",
    "com.apple.PurpleBuddy",
    # names no binary we hold mentions -- pure hypothesis, cheap to test
    "com.apple.springboard.buddycomplete",
    "com.apple.springboard.setupcomplete",
]

HOLD_S = 12.0


def log(msg: str) -> None:
    print(f"[{time.strftime('%H:%M:%S')}] {msg}", flush=True)


async def try_state(svc, name: str, state: int) -> str:
    try:
        await asyncio.wait_for(
            svc.send_plist({"Command": "SetNotificationState",
                            "Name": name, "State": state}), timeout=5.0)
    except Exception as exc:  # noqa: BLE001
        return f"set-fail {type(exc).__name__}: {exc}"
    # drain any reply/relay so the pipe does not back up
    try:
        await asyncio.wait_for(svc.recv_plist(), timeout=1.5)
    except Exception:  # noqa: BLE001
        pass
    return "set-ok"


async def try_post(svc, name: str) -> str:
    try:
        await asyncio.wait_for(
            svc.send_plist({"Command": "PostNotification", "Name": name}),
            timeout=5.0)
    except Exception as exc:  # noqa: BLE001
        return f"post-fail {type(exc).__name__}: {exc}"
    try:
        await asyncio.wait_for(svc.recv_plist(), timeout=1.5)
    except Exception:  # noqa: BLE001
        pass
    return "post-ok"


async def amain() -> int:
    C.ensure_dirs()
    out: dict = {"hold_s": HOLD_S, "results": {}}
    log("connecting usbmux")
    ld = await asyncio.wait_for(
        create_using_usbmux(serial=UDID, connection_type="USB"), timeout=30)
    log("connected")
    try:
        async with NotificationProxyService(ld, insecure=False, timeout=4) as np:
            svc = np.service
            log("service up, starting sweep")
            for n in CANDIDATES:
                rec: dict = {}
                out["results"][n] = rec
                log(f"--- {n}")
                rec["set1"] = await try_state(svc, n, 1)
                log(f"    {rec['set1']}")
                rec["post"] = await try_post(svc, n)
                log(f"    {rec['post']}   holding {HOLD_S}s from "
                    f"{time.strftime('%H:%M:%S')}")
                await asyncio.sleep(HOLD_S)
                rec["set0"] = await try_state(svc, n, 0)
                log(f"    reverted {rec['set0']}")
                await asyncio.sleep(2.0)
            log("sweep done")
    finally:
        try:
            await asyncio.wait_for(ld.close(), timeout=8)
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"np-setstate-{C.stamp()}.json"
        p.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
        log(f"saved {p}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(asyncio.wait_for(amain(), timeout=240)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
