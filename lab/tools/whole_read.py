"""Read every candidate preference domain whole (key=None) and locate the writes.

writability_probe + sib_write established three write behaviors on lockdown:
  - lowercase junk key            -> lands (visible in whole-dict read)
  - lowercase SetupDone,
    lowercase SetupFinishedAllSteps -> SetProhibitedError
  - lowercase iTunesSetupComplete,
    lowercase FirstPurpleBuddyCompletion, everything capitalized
                                   -> accepted, absent from read-back

The absent-but-accepted writes may have been redirected to their canonical
domain (iTunesSetupComplete -> com.apple.mobile.iTunes) rather than dropped.
pymobiledevice3's get_value(key=None, domain=X) sends a bare Domain GetValue,
which is the plain whole-dict read -- unlike the capitalized PurpleBuddy
handler (which ignores the key) it has no special casing.

Read-only.

Evidence: lab/snapshots/whole-read-<stamp>.json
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

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")  # iPhone 12, A14 -- pin, 2nd phone can hijack

DOMAINS = [
    "com.apple.purplebuddy",
    "com.apple.PurpleBuddy",
    "com.apple.mobile.iTunes",
]

WATCH = ("setup", "done", "buddy", "activ", "complete", "state", "xearo")


def log(m: str) -> None:
    print(f"[{time.strftime('%H:%M:%S')}] {m}", flush=True)


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ev: dict = {}
    try:
        for dom in DOMAINS:
            try:
                v = await ld.get_value(domain=dom)  # key=None -> whole domain
                rec = v if isinstance(v, dict) else {"__scalar__": repr(v)}
            except Exception as exc:  # noqa: BLE001
                rec = {"__error__": f"{type(exc).__name__}: {exc}"}
            ev[dom] = rec
            if "__error__" in rec:
                log(f"{dom}: ERROR {rec['__error__']}")
                continue
            log(f"{dom}: {len(rec)} keys")
            for k in sorted(rec):
                if any(t in k.lower() for t in WATCH):
                    log(f"    {k} = {rec[k]!r}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"whole-read-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        log(f"saved {p}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(asyncio.wait_for(amain(), timeout=90)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
