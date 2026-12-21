"""Send the command names that exist only in the daemon's literal pool.

The lockdown dispatcher handles seven commands. A second group of command
strings (StoreDCRTRequest, StoreOICRequest, WriteLogBridgeOSRequest,
LockdownActivationRecord, ...) is referenced only from a __const string table,
with no code reference to the table entry. This probe measures what the live
daemon does when each name arrives on the lockdown service: unknown-command
error, a real response, or a connection drop.

No Delete* commands are sent; no record is stored.

Evidence: lab/snapshots/ma-unhandled-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import sys
import time

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402

SERVICE = "com.apple.mobileactivationd"

# name -> value (None = omit Value)
CASES = [
    ("LockdownActivationRecord", {"AccountToken": b"\x00", "UniqueDeviceID": "x"}),
    ("StoreOICRequest", {"OIC": b"\x00"}),
    ("StoreDCRTRequest", {"DCRT": b"\x00"}),
    ("WriteLogBridgeOSRequest", {"Log": b"\x00"}),
    ("certify-me", {}),
    ("GetActivationLockStateRequest", None),
    ("GetUCRTVersionInfoRequest", None),
    ("GetUCRTDEPEnrollmentStateRequest", None),
    ("CopyUCRTRequest", None),
]


async def send(ld, name, value):
    payload = {"Command": name}
    if value is not None:
        payload["Value"] = value
    try:
        async with await ld.start_lockdown_service(SERVICE) as svc:
            resp = await asyncio.wait_for(svc.send_recv_plist(payload), timeout=12)
        return {"resp": str(resp)[:900]}
    except Exception as exc:  # noqa: BLE001
        return {"exc": f"{type(exc).__name__}: {exc}"}


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    stamp = time.strftime("%Y%m%d-%H%M%S")
    rows = []
    ld = await create_using_usbmux()
    try:
        for name, value in CASES:
            row = {"command": name, **await send(ld, name, value)}
            rows.append(row)
            print(f"{name:<38} {row.get('resp', row.get('exc'))}")
            await asyncio.sleep(0.5)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    out = C.SNAPSHOTS / f"ma-unhandled-{stamp}.json"
    out.write_text(json.dumps(rows, indent=2, default=str), encoding="utf-8")
    print("[*] evidence:", out)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
