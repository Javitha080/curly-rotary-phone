"""Dump complete lockdown preference domains (GetValue with no key).

`lockdownd` returns every key in a domain when none is named.  Three domains
matter for the UI-lock question and none has ever been read in full:

  com.apple.purplebuddy   -- Setup's own state; already saw SetupDone = False
  com.apple.springboard   -- SpringBoard's persisted view of the world
  com.apple.Accessibility -- where AssistiveTouchEnabledByiTunes = 1 came from

Read-only: GetValue only, no SetValue anywhere.

Evidence: lab/snapshots/domains-full-<stamp>.json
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

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")  # iPhone 12, A14 -- pin, 2nd phone can hijack

DOMAINS = [
    "com.apple.purplebuddy",
    "com.apple.springboard",
    "com.apple.Accessibility",
    "com.apple.Setup",
    "com.apple.mobile.buddy",
    "com.apple.mobileactivationd",
    "com.apple.international",
    "com.apple.mobile.iTunes",
]


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    out: dict = {}
    try:
        for dom in DOMAINS:
            try:
                v = await ld.get_value(domain=dom)
                out[dom] = v
                if isinstance(v, dict):
                    print(f"\n== {dom}  ({len(v)} keys) ==", flush=True)
                    for k in sorted(v):
                        print(f"   {k:<48} {str(v[k])[:100]}")
                else:
                    print(f"\n== {dom} = {str(v)[:200]}")
            except Exception as exc:  # noqa: BLE001
                out[dom] = f"<{type(exc).__name__}: {exc}>"
                print(f"\n== {dom} ERR {type(exc).__name__}: {exc}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"domains-full-{C.stamp()}.json"
        p.write_text(json.dumps(out, indent=2, default=str, sort_keys=True),
                     encoding="utf-8")
        print("\nsaved", p)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(amain()))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
