"""SetValue probe: com.apple.security.mac.amfi / DeveloperModeStatus.

Read path is known-working (mounter query-developer-mode-status -> false).
This probes whether lockdownd accepts a SetValue on the same domain/key
while unactivated. Read-back after; restore to false if it flips.

Non-destructive per lab rules: single key, restored on success.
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
DOMAIN = "com.apple.security.mac.amfi"
KEY = "DeveloperModeStatus"
SNAP = pathlib.Path(__file__).resolve().parents[1] / "snapshots"
out: dict = {"ts": dt.datetime.now().isoformat(timespec="seconds")}


async def read_status(ld) -> object:
    try:
        return await ld.get_value(domain=DOMAIN, key=KEY)
    except Exception as e:  # noqa: BLE001
        return f"ERR {type(e).__name__}: {e}"


async def main() -> int:
    ld = await create_using_usbmux(serial=UDID)
    out["before"] = await read_status(ld)

    # attempt the flip
    try:
        await ld.set_value(True, DOMAIN, KEY)
        out["set_true"] = "accepted"
    except Exception as e:  # noqa: BLE001
        out["set_true"] = f"REFUSED: {type(e).__name__}: {e}"

    out["after_true"] = await read_status(ld)

    # restore if it flipped (probe cleanup)
    if out["set_true"] == "accepted":
        try:
            await ld.set_value(False, DOMAIN, KEY)
            out["restore_false"] = "done"
        except Exception as e:  # noqa: BLE001
            out["restore_false"] = f"ERR {type(e).__name__}: {e}"
        out["final"] = await read_status(ld)

    print(json.dumps(out, indent=2))
    p = SNAP / f"setvalue-devmode-{dt.datetime.now():%Y%m%d-%H%M%S}.json"
    p.write_text(json.dumps(out, indent=2), encoding="utf-8")
    print(f"saved {p}")
    return 0


if __name__ == "__main__":
    sys.exit(asyncio.run(main()))
