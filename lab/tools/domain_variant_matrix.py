"""Domain-variant matrix: dodge lockdownd's SetValue denylist while still
landing in the REAL com.apple.purplebuddy.plist.

Facts established so far:
  - denylist keys: SetupDone, SetupFinishedAllSteps (SetProhibitedError)
    on domain 'com.apple.purplebuddy'; capitalized 'com.apple.PurpleBuddy'
    is a special whole-dict handler that silently drops writes.
  - path-form domains (/private/var/...) bypass the denylist entirely but
    write a SIDE file (identity reads prove it: canonical keys are
    MissingValue through the path form).
  - iOS rootfs is APFS, default CASE-INSENSITIVE: a domain string that is
    not byte-equal to 'com.apple.purplebuddy' misses an exact-match
    denylist, yet CFPreferences resolves <variant>.plist to the SAME
    inode as com.apple.purplebuddy.plist -> load full dict, set key,
    write back -> gate flips, siblings preserved.

Cases (SetupDone=True unless noted):
  G control  canonical + value False   -> expect SetProhibited (value-sensitivity check)
  H control  canonical + value True    -> expect SetProhibited (reverify)
  A com.APPLE.purplebuddy
  B COM.APPLE.PURPLEBUDDY
  C ./com.apple.purplebuddy            (dot segment)
  D 'com.apple.purplebuddy '           (trailing space)
  E 'com.apple.purplebuddy.'           (trailing dot)
  F foo/../com.apple.purplebuddy       (traversal)

After every case: read back via the SAME variant (fresh CFPreferences
view), canonical lowercase, and the capitalized whole dict.  Any variant
that reads True on its own channel while canonical stays False = side
file (harmless, remove it).  Any variant that flips canonical/caps True =
REAL FILE LANDED -> keep, then a reboot decides if cfprefsd cache was
stale.

Evidence: lab/snapshots/domain-variant-<stamp>.json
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

CANON = "com.apple.purplebuddy"
CAPS = "com.apple.PurpleBuddy"

CASES = [
    ("G_ctrl_false", CANON, False),
    ("H_ctrl_true", CANON, True),
    ("A_mixed_case", "com.APPLE.purplebuddy", True),
    ("B_upper", "COM.APPLE.PURPLEBUDDY", True),
    ("C_dotseg", "./com.apple.purplebuddy", True),
    ("D_trailspace", "com.apple.purplebuddy ", True),
    ("E_traildot", "com.apple.purplebuddy.", True),
    ("F_traversal", "foo/../com.apple.purplebuddy", True),
]


def log(m: str) -> None:
    print(f"[{time.strftime('%H:%M:%S')}] {m}", flush=True)


async def try_get(ld, key, domain):
    try:
        return await ld.get_value(key=key, domain=domain)
    except Exception as exc:  # noqa: BLE001
        return f"{type(exc).__name__}: {exc}"


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ev: dict = {"cases": {}}
    side_files: list[str] = []
    try:
        ev["baseline"] = {
            "canonical": await try_get(ld, "SetupDone", CANON),
            "caps": await try_get(ld, None, CAPS),
        }
        log(f"baseline canonical SetupDone={ev['baseline']['canonical']!r} "
            f"caps_keys={len(ev['baseline']['caps']) if isinstance(ev['baseline']['caps'], dict) else ev['baseline']['caps']}")

        for name, dom, val in CASES:
            rec: dict = {"domain": dom, "value": val}
            try:
                r = await ld.set_value(val, key="SetupDone", domain=dom)
                rec["set"] = {"ok": True, "resp": r}
            except Exception as exc:  # noqa: BLE001
                rec["set"] = {"ok": False,
                              "error": f"{type(exc).__name__}: {exc}"}
                log(f"{name:<14} SET RAISED {type(exc).__name__}: {exc}")
                ev["cases"][name] = rec
                continue

            await asyncio.sleep(0.4)
            rec["get_same"] = await try_get(ld, "SetupDone", dom)
            rec["get_canon"] = await try_get(ld, "SetupDone", CANON)
            caps = await try_get(ld, None, CAPS)
            rec["caps_setupdone"] = (caps.get("SetupDone")
                                     if isinstance(caps, dict) else caps)
            ev["cases"][name] = rec
            log(f"{name:<14} set=OK same={rec['get_same']!r} "
                f"canon={rec['get_canon']!r} caps={rec['caps_setupdone']!r}")

            same_true = rec["get_same"] is True
            canon_true = rec["get_canon"] is True
            if same_true and not canon_true and dom != CANON:
                side_files.append(dom)
                # remove side-file key to keep things tidy
                try:
                    await ld.remove_value(key="SetupDone", domain=dom)
                    rec["cleanup"] = "removed"
                    log(f"{name:<14} side file -> RemoveValue done")
                except Exception as exc:  # noqa: BLE001
                    rec["cleanup"] = f"{type(exc).__name__}: {exc}"
                    log(f"{name:<14} side cleanup FAILED {exc}")

        # final state
        ev["final"] = {
            "canonical": await try_get(ld, "SetupDone", CANON),
            "caps": await try_get(ld, None, CAPS),
            "activation": await try_get(ld, "ActivationState", None),
            "brick": await try_get(ld, "BrickState", None),
        }
        log(f"final canonical SetupDone={ev['final']['canonical']!r} "
            f"activation={ev['final']['activation']!r} brick={ev['final']['brick']!r}")
        ev["side_files"] = side_files
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"domain-variant-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        log(f"saved {p}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(asyncio.wait_for(amain(), timeout=180)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
