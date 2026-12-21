"""Write the sibling completion keys on the REAL (lowercase) path and watch.

writability_probe.py established:
  - lowercase domain writes land in the real plist (junk key appeared in the
    whole-dict read-back);
  - lowercase SetupDone is key-denylisted (SetProhibitedError);
  - the capitalized domain is a no-op handler for writes.

So the denylist is per-key.  lockdownd's own string table carries four more
completion keys next to SetupDone:

    SetupFinishedAllSteps, iTunesSetupComplete,
    FirstPurpleBuddyCompletion, SetupState

Hypothesis: the "Buddy has not completed" check reads any of them, not just
SetupDone -- Activate.c historically completed setup by writing this plist,
and the reference completed-state plist is what a backup restore would plant.

Only pure-completion BOOLS are written (never SetupState -- its enum is
unknown and a wrong value could regress Setup's flow machine, which is our
other live path).  Every write is read back through the capitalized whole-dict
view (that view reads the file).  Timestamps are printed for syslog
correlation -- the capture lab/logs/sib-write.log must be running.

Evidence: lab/snapshots/sib-write-<stamp>.json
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

CAP = "com.apple.PurpleBuddy"
LOW = "com.apple.purplebuddy"

BOOLS = [
    ("SetupFinishedAllSteps", True),
    ("iTunesSetupComplete", True),
    ("FirstPurpleBuddyCompletion", True),
]


def log(m: str) -> None:
    print(f"[{time.strftime('%H:%M:%S')}] {m}", flush=True)


async def whole(ld, dom: str) -> dict:
    try:
        v = await ld.get_value(key="SetupDone", domain=dom)
        return v if isinstance(v, dict) else {"__scalar__": repr(v)}
    except Exception as exc:  # noqa: BLE001
        return {"__error__": f"{type(exc).__name__}: {exc}"}


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ev: dict = {"writes": []}
    try:
        before = await whole(ld, CAP)
        ev["before"] = before
        log(f"before: {len(before)} keys, SetupDone={before.get('SetupDone')!r}")

        for key, val in BOOLS:
            log(f"LOW set {key} = {val!r}")
            rec: dict = {"key": key, "value": val}
            try:
                await ld.set_value(val, LOW, key)
                rec["set"] = "accepted"
                log("  accepted")
            except Exception as exc:  # noqa: BLE001
                rec["set"] = f"REJECTED {type(exc).__name__}: {exc}"
                log(f"  {rec['set']}")
            ev["writes"].append(rec)

        await asyncio.sleep(2.0)
        after = await whole(ld, CAP)
        ev["after"] = after
        added = sorted(set(after) - set(before))
        changed = {k: [repr(before[k]), repr(after[k])]
                   for k in set(after) & set(before) if after[k] != before[k]}
        ev["diff"] = {"added": added, "changed": changed}
        log(f"after: {len(after)} keys")
        log(f"diff added={added}")
        log(f"diff changed={changed}")
        for key, _ in BOOLS:
            log(f"  read-back {key} = {after.get(key, '<absent>')!r}")
        log(f"  gate SetupDone = {after.get('SetupDone')!r}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"sib-write-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        log(f"saved {p}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(asyncio.wait_for(amain(), timeout=120)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
