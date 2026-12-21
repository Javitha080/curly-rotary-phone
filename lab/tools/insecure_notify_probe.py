"""Probe com.apple.mobile.insecure_notification_proxy on 24B156.

The service is in the USB hello whitelist (ld-startservice-extra-*). This run
registers a small set of activation/setup notifications, posts the two
setup-state names, and records anything relayed. Read-only except for the
notification posts; the same posts via the secure proxy produced no state
change in the 2026-12-10 pass.

    python lab/tools/insecure_notify_probe.py
"""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.exceptions import NotificationTimeoutError  # noqa: E402
from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.notification_proxy import NotificationProxyService  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")

OBSERVE = [
    "com.apple.mobile.lockdown.activation_state",
    "com.apple.purplebuddy.setupdone",
    "com.apple.purplebuddy.setupexited",
    "com.apple.springboard.lockstate",
    "com.apple.springboard.hasBlankedScreen",
    "com.apple.mobileactivationd.activation_state",
]
POST = [
    "com.apple.purplebuddy.setupdone",
    "com.apple.mobile.lockdown.activation_state",
]


async def read_state(ld) -> dict:
    out = {}
    for key in ("ActivationState", "BrickState"):
        try:
            out[key] = await asyncio.wait_for(ld.get_value(key=key), timeout=8)
        except Exception as e:  # noqa: BLE001
            out[key] = f"<{type(e).__name__}: {e}>"
    try:
        out["SetupDone"] = await asyncio.wait_for(
            ld.get_value(domain="com.apple.purplebuddy", key="SetupDone"), timeout=8)
    except Exception as e:  # noqa: BLE001
        out["SetupDone"] = f"<{type(e).__name__}: {e}>"
    return out


async def main() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB", autopair=False)
    report: dict = {"ts": C.now_iso(), "udid": UDID, "observe": OBSERVE, "post": POST}
    report["state_before"] = await read_state(ld)

    received: list = []
    try:
        async with NotificationProxyService(ld, insecure=True) as np:
            for name in OBSERVE:
                try:
                    await np.notify_register_dispatch(name)
                    report.setdefault("registered", []).append(name)
                except Exception as e:  # noqa: BLE001
                    report.setdefault("register_errors", {})[name] = f"{type(e).__name__}: {e}"
            await asyncio.sleep(1.0)
            for name in POST:
                try:
                    await np.notify_post(name)
                    report.setdefault("posted", []).append(name)
                except Exception as e:  # noqa: BLE001
                    report.setdefault("post_errors", {})[name] = f"{type(e).__name__}: {e}"
            end = time.time() + 6
            while time.time() < end:
                try:
                    msg = await asyncio.wait_for(np.receive_notification().__anext__(), 3)
                    received.append(msg)
                    print("  RELAY", repr(msg)[:200], flush=True)
                except (asyncio.TimeoutError, NotificationTimeoutError):
                    continue
                except StopAsyncIteration:
                    break
    except Exception as e:  # noqa: BLE001
        report["service_error"] = f"{type(e).__name__}: {e}"
        print("[!] service error:", report["service_error"], flush=True)

    report["received"] = received
    report["state_after"] = await read_state(ld)
    out = C.SNAPSHOTS / f"insecure-notify-{time.strftime('%Y%m%d-%H%M%S')}.json"
    out.write_text(json.dumps(report, indent=2, default=str), encoding="utf-8")
    print("state before:", report["state_before"])
    print("state after :", report["state_after"])
    print("wrote", out)
    try:
        await ld.close()
    except Exception:  # noqa: BLE001
        pass
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
