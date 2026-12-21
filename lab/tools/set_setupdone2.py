"""Try the capitalized com.apple.PurpleBuddy domain for a SetupDone write.

buddy-keys2.py showed that domain is case-sensitive and that
`com.apple.PurpleBuddy` returns the whole 11-key dict for ANY key (control key
included), while `com.apple.purplebuddy` accepts only the named key.  Two
different strings through lockdownd's dispatcher -> possibly two different
entries in its allow/deny table.  lowercase was refused:

    SetProhibitedError: lockdownd does not allow changing this value.

The full domain is captured before and after so the change can be reverted and
so a write that lands in a *different* plist is visible as a diff.

Evidence: lab/snapshots/setupdone2-<stamp>.json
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
KEY = "SetupDone"
WANT = True

# ordered: the string that returned the whole dict first, then the known one
DOMAINS = ["com.apple.PurpleBuddy", "com.apple.purplebuddy"]


async def whole_domain(ld, dom: str) -> dict:
    """The capitalized domain hands back the entire dict for any key."""
    try:
        v = await ld.get_value(key=KEY, domain=dom)
        return v if isinstance(v, dict) else {"__scalar__": repr(v)}
    except Exception as exc:  # noqa: BLE001
        return {"__error__": f"{type(exc).__name__}: {exc}"}


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ev: dict = {"key": KEY, "want": WANT, "domains": {}}
    try:
        before = {d: await whole_domain(ld, d) for d in DOMAINS}
        ev["before"] = before
        for d in DOMAINS:
            print(f"before[{d}]: SetupDone={before[d].get(KEY, '<n/a>')!r} "
                  f"({len(before[d])} keys)", flush=True)

        target = DOMAINS[0]
        print(f"\nset {target} / {KEY} = {WANT}", flush=True)
        try:
            await ld.set_value(WANT, target, KEY)
            ev["set_response"] = "accepted"
            print("  request accepted", flush=True)
        except Exception as exc:  # noqa: BLE001
            ev["set_response"] = f"{type(exc).__name__}: {exc}"
            print(f"  REJECTED {type(exc).__name__}: {exc}", flush=True)
            return 1

        await asyncio.sleep(1.5)
        after = {d: await whole_domain(ld, d) for d in DOMAINS}
        ev["after"] = after
        for d in DOMAINS:
            print(f"after [{d}]: SetupDone={after[d].get(KEY, '<n/a>')!r} "
                  f"({len(after[d])} keys)", flush=True)

        ev["verified"] = any(after[d].get(KEY) is WANT for d in DOMAINS)
        print(f"\nverified: {ev['verified']}", flush=True)

        # any key that appeared/disappeared -- a silent second-plist write
        ev["diff"] = {}
        for d in DOMAINS:
            b, a = before[d], after[d]
            ev["diff"][d] = {
                "added": sorted(set(a) - set(b)),
                "removed": sorted(set(b) - set(a)),
                "changed": {k: [repr(b[k]), repr(a[k])]
                            for k in set(a) & set(b) if a[k] != b[k]},
            }
            print(f"diff[{d}]: {ev['diff'][d]}", flush=True)

        await asyncio.sleep(4.0)
        late = {d: await whole_domain(ld, d) for d in DOMAINS}
        ev["after_late"] = late
        print(f"after+4s SetupDone: "
              f"{ {d: late[d].get(KEY) for d in DOMAINS} }", flush=True)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"setupdone2-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        print("saved", p)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(amain()))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
