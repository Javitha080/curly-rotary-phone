"""Probe com.apple.amfi.lockdown on the Unactivated device.

action 0 = reveal Developer Mode toggle (creates AMFIShowOverridePath only)
action 1 = enable Developer Mode (reboots the device)
action 2 = accept the post-restart confirmation

Stage 1 runs action 0 and re-reads the mounter's developer-mode status.
Stage 2 (--enable) runs action 1 and waits for reconnect, then action 2.
No restore/NVRAM writes.

Evidence: lab/snapshots/amfi-<stamp>.json
"""
from __future__ import annotations

import argparse
import asyncio
import json
import sys
import time

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402

UDID = "00008101-001A20C201FA001E"
AMFI_SERVICE = "com.apple.amfi.lockdown"


def err(exc: BaseException) -> str:
    return f"{type(exc).__name__}: {exc}"


async def mounter_mode(ld) -> dict:
    from pymobiledevice3.services.mobile_image_mounter import MobileImageMounterService

    try:
        async with MobileImageMounterService(ld) as mnt:
            resp = await asyncio.wait_for(mnt._send_recv({"Command": "QueryDeveloperModeStatus"}), timeout=20)
        return {"query": resp}
    except Exception as exc:  # noqa: BLE001
        return {"query": err(exc)}


async def send_action(ld, action: int) -> dict:
    try:
        svc = await asyncio.wait_for(ld.start_lockdown_service(AMFI_SERVICE), timeout=20)
    except Exception as exc:  # noqa: BLE001
        return {"start": err(exc)}
    try:
        resp = await asyncio.wait_for(svc.send_recv_plist({"action": action}), timeout=30)
        return {"resp": json.loads(json.dumps(resp, default=str))}
    except Exception as exc:  # noqa: BLE001
        return {"send": err(exc)}
    finally:
        try:
            await svc.close()
        except Exception:  # noqa: BLE001
            pass


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    parser = argparse.ArgumentParser()
    parser.add_argument("--enable", action="store_true", help="also run action 1 (reboot) and action 2")
    args = parser.parse_args()

    stamp = time.strftime("%Y%m%d-%H%M%S")
    out: dict = {"stamp": stamp}
    ld = await create_using_usbmux(serial=UDID)
    try:
        out["before"] = await mounter_mode(ld)
        out["pref_before"] = await asyncio.wait_for(
            ld.get_value(domain="com.apple.security.mac.amfi", key="DeveloperModeStatus"), timeout=20
        )
        out["reveal"] = await send_action(ld, 0)
        print("[*] reveal:", out["reveal"])
        out["after_reveal"] = await mounter_mode(ld)
        print("[*] status after reveal:", out["after_reveal"])

        if args.enable:
            out["enable"] = await send_action(ld, 1)
            print("[*] enable:", out["enable"])
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    dest = C.SNAPSHOTS / f"amfi-{stamp}.json"
    dest.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
    print("[*] evidence:", dest)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
