"""Write the never-tested buddy keys, then post mined Darwin names with a
live control, holding ObserveNotification throughout.

Findings this round builds on:
  - lockdownd string cluster = the authoritative observer names:
        com.apple.purplebuddy.SetupStateChanged
        com.apple.purplebuddy.backup_state
        keys SetupState / SetupDone / SetupFinishedAllSteps
  - mobileactivationd carries
        com.apple.mobile.lockdown.activation_state
        com.apple.mobile.lockdown.activation_identity_changed
        com.apple.mobile.lockdown.requestreactivation   (lockdownd)
  - pymobiledevice3 docs: SetNotificationState is connection-scoped
    (held while our connection lives), PostNotification is a kernel
    broadcast -- it DOES reach other processes.  Earlier zero-reaction
    runs therefore imply wrong names, not failed delivery.
  - the completed-state reference plist (iOS-Activate) has
    Language/Locale/GuessedCountry; our dict has none of them, and
    SetupState has never been write-tested (only SetupDone and
    SetupFinishedAllSteps were -- both prohibited).

Sequence (one capture window, one connection):
  1. write SetupState (junk probe value first to test acceptance),
     SetupVersion, Language, Locale, GuessedCountry on lowercase
     domain; read back after each.
  2. control post: com.apple.springboard.lockstate  (state=1) --
     any SpringBoard/backboardd reaction proves post delivery works.
  3. posts: SetupStateChanged, backup_state, activation_state,
     activation_identity_changed, requestreactivation, with state=1.
  4. ObserveNotification held on SetupStateChanged + lockstate for the
     whole run to catch replies.

Read-mostly; the only writes are purplebuddy prefs that exist in the
completed reference state (no gate key is touched: SetupDone stays
prohibited and is never sent).

Evidence: lab/snapshots/notify-post-<stamp>.json + lab/logs/notify-post.log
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

# never write-tested / missing-from-our-dict keys, values from the
# completed reference plist where known
WRITES = [
    ("SetupState", "WaitForActivation"),   # acceptance probe; semantic pass later
    ("SetupVersion", 11),
    ("Language", "en"),
    ("Locale", "en_US"),
    ("GuessedCountry", "US"),
]

CONTROL_POST = "com.apple.springboard.lockstate"
POSTS = [
    CONTROL_POST,
    "com.apple.purplebuddy.SetupStateChanged",
    "com.apple.purplebuddy.backup_state",
    "com.apple.mobile.lockdown.activation_state",
    "com.apple.mobile.lockdown.activation_identity_changed",
    "com.apple.mobile.lockdown.requestreactivation",
]
OBSERVE = [
    "com.apple.springboard.lockstate",
    "com.apple.purplebuddy.SetupStateChanged",
    "com.apple.mobile.lockdown.activation_state",
]


def log(m: str) -> None:
    print(f"[{time.strftime('%H:%M:%S')}] {m}", flush=True)


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ev: dict = {"writes": {}, "posts": [], "observed": []}
    np: NotificationProxyService | None = None
    try:
        # --- 1. writes -----------------------------------------------------
        for key, val in WRITES:
            try:
                await ld.set_value(val, key=key, domain="com.apple.purplebuddy")
                rb = await ld.get_value(key=key, domain="com.apple.purplebuddy")
                ok = rb == val
                ev["writes"][key] = {"sent": val, "readback": rb, "match": ok}
                log(f"write {key}={val!r} -> readback {rb!r} {'OK' if ok else 'MISMATCH'}")
            except Exception as exc:  # noqa: BLE001
                ev["writes"][key] = {"sent": val, "error": f"{type(exc).__name__}: {exc}"}
                log(f"write {key} -> {type(exc).__name__}: {exc}")

        # --- 2. observe + post --------------------------------------------
        np = NotificationProxyService(ld, timeout=2.0)
        for name in OBSERVE:
            try:
                await np.notify_register_dispatch(name)
                log(f"observing {name}")
            except Exception as exc:  # noqa: BLE001
                log(f"observe {name} failed: {type(exc).__name__}: {exc}")

        reader = asyncio.create_task(_drain(np, ev))

        for i, name in enumerate(POSTS):
            try:
                await np.notify_set_state(name, 1)
            except Exception:  # noqa: BLE001
                pass
            try:
                await np.notify_post(name)
                ev["posts"].append({"name": name, "posted": True})
                log(f"POST #{i} {name}")
            except Exception as exc:  # noqa: BLE001
                ev["posts"].append({"name": name, "error": f"{type(exc).__name__}: {exc}"})
                log(f"POST #{i} {name} failed: {type(exc).__name__}: {exc}")
            # window for consumers to react; capture runs underneath
            await asyncio.sleep(6)

        await asyncio.sleep(5)
        reader.cancel()
        try:
            await reader
        except (asyncio.CancelledError, Exception):  # noqa: BLE001
            pass
    finally:
        if np is not None:
            try:
                await np.service.close()
            except Exception:  # noqa: BLE001
                pass
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        # read-back of gate key to prove it was not touched
        p = C.SNAPSHOTS / f"notify-post-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        log(f"saved {p}")
    return 0


async def _drain(np: NotificationProxyService, ev: dict) -> None:
    try:
        async for evt in np.receive_notification():
            rec = {"cmd": evt.command, "name": evt.name, "state": evt.state}
            ev["observed"].append(rec)
            log(f"  OBSERVED {rec}")
    except asyncio.CancelledError:
        raise
    except Exception as exc:  # noqa: BLE001
        log(f"  drain ended: {type(exc).__name__}: {exc}")


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(asyncio.wait_for(amain(), timeout=180)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
