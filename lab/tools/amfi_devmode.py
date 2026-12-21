"""Direct probe of com.apple.amfi.lockdown on the unactivated device.

The service was never in the brute-force enum. Steps:
  1. query developer-mode status (lockdown, known-working read path)
  2. StartService com.apple.amfi.lockdown -> offered or refused?
  3. if up: action 0 (reveal toggle) -> response
  4. if up: action 1 (enable, device reboots) -> response, wait reconnect,
     action 2 (post-restart accept)
  5. re-read developer-mode status + ActivationState/BrickState two-channel

Non-destructive: reveal/enable only touch the Developer Mode flag; reboot
channel previously proven. No NVRAM, no writes.
"""
from __future__ import annotations

import asyncio
import datetime as dt
import json
import os
import pathlib
import sys

from pymobiledevice3.lockdown import create_using_usbmux

UDID = os.environ.get("TARGET_UDID", "00008101-001A20C201FA001E")
SERVICE = "com.apple.amfi.lockdown"
SNAP = pathlib.Path(__file__).resolve().parents[1] / "snapshots"

out: dict = {"ts": dt.datetime.now().isoformat(timespec="seconds")}


async def main() -> int:
    ld = await create_using_usbmux(serial=UDID)
    out["udid"] = ld.udid

    # 1. status read path
    try:
        out["devmode_before"] = await ld.get_developer_mode_status()
    except Exception as e:  # noqa: BLE001
        out["devmode_before"] = f"ERR {type(e).__name__}: {e}"

    # state two-channel
    out["ActivationState"] = str(await ld.get_value(key="ActivationState"))
    out["BrickState"] = str(await ld.get_value(key="BrickState"))

    # 2. start the service raw
    try:
        svc = await ld.start_lockdown_service(SERVICE)
        out["service_start"] = "OK"
    except Exception as e:  # noqa: BLE001
        out["service_start"] = f"REFUSED: {type(e).__name__}: {e}"
        # try a couple of alternate spellings used across iOS versions
        for alt in ("com.apple.amfi", "com.apple.mobile.amfi.lockdown",
                    "amfi.lockdown"):
            try:
                svc = await ld.start_lockdown_service(alt)
                out["service_start"] = f"OK via {alt}"
                SERVICE_ALT = alt
                break
            except Exception as e2:  # noqa: BLE001
                out[f"alt_{alt}"] = f"REFUSED: {type(e2).__name__}"
        else:
            print(json.dumps(out, indent=2))
            _save()
            return 2

    # 3. reveal (action 0)
    try:
        await svc.send_recv_plist({"action": 0})
        out["action0_reveal"] = "sent"
    except Exception as e:  # noqa: BLE001
        out["action0_reveal"] = f"ERR {type(e).__name__}: {e}"

    print(json.dumps(out, indent=2))
    _save()

    # 4. enable (action 1) -> device reboots. Gated behind --enable so the
    # CLI's own reconnect+accept dance can be used instead when possible.
    if "--enable" not in sys.argv or not str(out.get("action0_reveal", "")).startswith("sent"):
        out["action1_enable"] = "skipped (availability probe only)"
        print(json.dumps(out, indent=2))
        _save()
        return 0
    try:
        resp = await svc.send_recv_plist({"action": 1})
        out["action1_enable"] = resp
    except Exception as e:  # noqa: BLE001
        out["action1_enable"] = f"ERR {type(e).__name__}: {e}"
        print(json.dumps(out, indent=2))
        _save()
        return 4
    print("ENABLE SENT:", resp)
    _save()
    return 0


def _save() -> None:
    p = SNAP / f"amfi-devmode-{dt.datetime.now():%Y%m%d-%H%M%S}.json"
    p.write_text(json.dumps(out, indent=2), encoding="utf-8")
    print(f"saved {p}")


if __name__ == "__main__":
    sys.exit(asyncio.run(main()))
