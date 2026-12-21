"""Discriminators for where the path-form / variant SetValue actually lands.

Model A (shared physical file): path/variant domains resolve to the SAME
  plist inode as canonical (APFS case-insensitivity / CFPreferences literal
  path).  Then whole-file reads through the bypass domain should return the
  canonical 19-key dict, and canonical's view is just cfprefsd cache.
Model B (side namespace): bypass domains create separate cfprefsd entries /
  separate files.  Whole-file read through bypass domain returns only the
  keys written through THAT domain (or Missing).

Probes (read-only except one throwaway key):
  1. GET key=None via path domain  -> dict? side-dict? Missing?
  2. GET key=None via mixed-case variant (no live write yet)
  3. GET SetupDone canonical (re-check convergence of the 10:21 path write)
  4. write junk key through variant, GET key=None via variant AND via
     canonical -> if canonical sees the junk key, namespaces converge.
     (junk key is removable and harmless)
  5. cleanup junk from variant; verify canonical dict unchanged.

Evidence: lab/snapshots/ns-discrim-<stamp>.json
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

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")  # iPhone 12, A14 -- pin

PATH_FULL = "/private/var/mobile/Library/Preferences/com.apple.purplebuddy.plist"
CANON = "com.apple.purplebuddy"
CAPS = "com.apple.PurpleBuddy"
VAR = "com.APPLE.purplebuddy"
JUNK = "Xe0nNsDiscrim"


def log(m: str) -> None:
    print(f"[{time.strftime('%H:%M:%S')}] {m}", flush=True)


async def try_get(ld, key, domain):
    try:
        return await ld.get_value(key=key, domain=domain)
    except Exception as exc:  # noqa: BLE001
        return f"{type(exc).__name__}: {exc}"


def brief(v):
    if isinstance(v, dict):
        return f"dict({len(v)}) keys={sorted(v)[:8]}"
    return repr(v)


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ev: dict = {}
    try:
        # 1. whole-file via path domain
        ev["path_whole"] = await try_get(ld, None, PATH_FULL)
        log(f"path whole-file -> {brief(ev['path_whole'])}")

        # 2. whole-file via variant (no live write there now)
        ev["var_whole_clean"] = await try_get(ld, None, VAR)
        log(f"variant whole-file (clean) -> {brief(ev['var_whole_clean'])}")

        # 3. canonical convergence re-check
        ev["canon_setupdone"] = await try_get(ld, "SetupDone", CANON)
        ev["path_setupdone"] = await try_get(ld, "SetupDone", PATH_FULL)
        log(f"canonical SetupDone={ev['canon_setupdone']!r} "
            f"path SetupDone={ev['path_setupdone']!r}")

        # 4. junk write through variant, cross-read
        try:
            r = await ld.set_value("ns-discrim", key=JUNK, domain=VAR)
            ev["junk_set"] = {"ok": True, "resp": r}
        except Exception as exc:  # noqa: BLE001
            ev["junk_set"] = {"ok": False, "error": f"{type(exc).__name__}: {exc}"}
        log(f"junk set via variant -> {ev['junk_set']}")
        await asyncio.sleep(0.5)

        ev["var_whole_after"] = await try_get(ld, None, VAR)
        ev["canon_junk"] = await try_get(ld, JUNK, CANON)
        ev["canon_whole"] = await try_get(ld, None, CAPS)
        ev["path_junk"] = await try_get(ld, JUNK, PATH_FULL)
        log(f"variant whole after junk -> {brief(ev['var_whole_after'])}")
        log(f"canonical sees junk? -> {ev['canon_junk']!r}")
        log(f"path sees junk? -> {ev['path_junk']!r}")
        log(f"caps whole -> {brief(ev['canon_whole'])}")

        # 5. cleanup
        try:
            await ld.remove_value(key=JUNK, domain=VAR)
            ev["junk_cleanup"] = "removed"
        except Exception as exc:  # noqa: BLE001
            ev["junk_cleanup"] = f"{type(exc).__name__}: {exc}"
        log(f"junk cleanup -> {ev['junk_cleanup']}")
        ev["canon_final"] = await try_get(ld, None, CAPS)
        log(f"caps final -> {brief(ev['canon_final'])}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"ns-discrim-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        log(f"saved {p}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(asyncio.wait_for(amain(), timeout=120)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
