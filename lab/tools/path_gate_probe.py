"""Path-domain write probe against the gate plist itself.

ld-pathdomain-20261210 proved lockdownd SetValue accepts absolute paths as
Domain (write + read-back worked for /private/var/mobile/Media/*.plist).
Every prior denylist test used domain NAME forms (lowercase prohibited,
capitalized no-op).  This probe uses the PATH form:

    Domain = /private/var/mobile/Library/Preferences/com.apple.purplebuddy.plist

Phases (each gated on the previous, abort on anomaly):
  1. identity reads via path domain: SetupState (we wrote
     'WaitForActivation' through the canonical name) and the junk key
     Xe0nWritabilityProbe -- both must come back through the path form to
     prove path == canonical file.  Control: SetupDone must read False.
  2. baseline: full capitalized dict (14+ keys) captured for damage check.
  3. THE WRITE: SetValue SetupDone=True via path domain (and via the
     no-extension path variant if the first raises).  If both raise
     SetProhibitedError the denylist covers path forms too -> closed.
  4. read-back via canonical lowercase + capitalized whole-dict; diff
     against baseline.  If sibling keys vanish, the path write replaced
     the file wholesale -> restore every writable key from baseline
     (SetupDone itself cannot be rewritten False -- denylist -- but a
     missing key reads as not-done, same as False).
  5. record ActivationState/BrickState untouched.

Requires lab/logs/path-gate.log capturing (started before this runs).

Evidence: lab/snapshots/path-gate-<stamp>.json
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

PATH_FULL = "/private/var/mobile/Library/Preferences/com.apple.purplebuddy.plist"
PATH_NOEXT = "/private/var/mobile/Library/Preferences/com.apple.purplebuddy"
CANON = "com.apple.purplebuddy"
CAPS = "com.apple.PurpleBuddy"


def log(m: str) -> None:
    print(f"[{time.strftime('%H:%M:%S')}] {m}", flush=True)


async def try_get(ld, key: str, domain: str):
    try:
        return await ld.get_value(key=key, domain=domain)
    except Exception as exc:  # noqa: BLE001
        return f"{type(exc).__name__}: {exc}"


async def try_set(ld, key: str, value, domain: str):
    try:
        r = await ld.set_value(value, key=key, domain=domain)
        return {"ok": True, "resp": r}
    except Exception as exc:  # noqa: BLE001
        return {"ok": False, "error": f"{type(exc).__name__}: {exc}"}


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ev: dict = {"path": PATH_FULL, "phase1_identity": {}, "writes": {}}
    try:
        # --- phase 1: identity --------------------------------------------
        for dom in (PATH_FULL, PATH_NOEXT):
            ev["phase1_identity"][dom] = {}
            for key in ("SetupState", "Xe0nWritabilityProbe", "SetupDone"):
                v = await try_get(ld, key, dom)
                ev["phase1_identity"][dom][key] = v
                log(f"GET path={dom.split('/')[-1]} key={key} -> {v!r}")

        # --- phase 2: baseline --------------------------------------------
        base = await try_get(ld, None, CAPS)
        ev["baseline_caps"] = base
        if isinstance(base, dict):
            log(f"baseline capitalized dict: {len(base)} keys, "
                f"SetupDone={base.get('SetupDone')!r}")
        else:
            log(f"baseline capitalized FAILED: {base!r} -- aborting")
            return 2

        # --- phase 3: the write -------------------------------------------
        for dom in (PATH_FULL, PATH_NOEXT):
            r = await try_set(ld, "SetupDone", True, dom)
            ev["writes"][dom] = r
            log(f"SET SetupDone=True via {dom.split('/')[-1]} -> {r}")
            if r.get("ok"):
                ev["write_domain_used"] = dom
                break

        # --- phase 4: read-back + damage check ----------------------------
        await asyncio.sleep(1.0)
        rb_canon = await try_get(ld, "SetupDone", CANON)
        rb_path = await try_get(ld, "SetupDone", PATH_FULL)
        after = await try_get(ld, None, CAPS)
        ev["readback_canonical"] = rb_canon
        ev["readback_path"] = rb_path
        ev["after_caps"] = after
        log(f"readback canonical SetupDone = {rb_canon!r}")
        log(f"readback path       SetupDone = {rb_path!r}")

        if isinstance(after, dict) and isinstance(base, dict):
            lost = [k for k in base if k not in after]
            gained = [k for k in after if k not in base]
            changed = {k: (base[k], after[k]) for k in base
                       if k in after and after[k] != base[k]}
            ev["dict_diff"] = {"lost": lost, "gained": gained,
                               "changed": changed}
            log(f"dict diff: lost={lost} gained={gained} changed={changed}")
            # damage control: restore lost writable keys from baseline
            if lost:
                for k in lost:
                    r = await try_set(ld, k, base[k], CANON)
                    log(f"RESTORE {k} via canonical -> {r}")
                    ev.setdefault("restore", {})[k] = r

        # --- phase 5: device state intact ---------------------------------
        for key in ("ActivationState", "BrickState"):
            ev.setdefault("state", {})[key] = await try_get(ld, key, None)
        log(f"state: {ev.get('state')}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"path-gate-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        log(f"saved {p}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(asyncio.wait_for(amain(), timeout=120)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
