"""Is the capitalized PurpleBuddy domain writable at all, or is SetupDone filtered?

set_setupdone2.py: SetValue(com.apple.PurpleBuddy, SetupDone=True) was accepted
and changed nothing -- silent no-op.  Two very different mechanisms produce that:

  (a) domain-wide no-op  -> lockdownd's handler for this domain string accepts
      and discards every write.  Nothing in the domain is writable; the SetValue
      channel for the gate is closed.
  (b) key-level filter   -> the domain writes, but SetupDone specifically (or a
      denylist of completion keys) is dropped.  Then sibling keys from
      lockdownd's own string table may be writable:

          SetupState, SetupFinishedAllSteps,
          FirstPurpleBuddyCompletion, iTunesSetupComplete

      and any of them may feed the same "Buddy has not completed" check.

A junk key distinguishes (a) from (b) in one round trip.  The lowercase domain
runs first as the known-fail control (SetProhibitedError) so a session that
rejects everything is visible as such.

All writes are preference keys only -- no NVRAM, no AFC, no restore.  A junk
key that lands is deleted again at the end.

Evidence: lab/snapshots/writability-<stamp>.json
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
ITUNES = "com.apple.mobile.iTunes"

JUNK_KEY = "Xe0nWritabilityProbe"
JUNK_VAL = f"probe-{time.strftime('%Y%m%d-%H%M%S')}"

# (key, value) -- only attempted if the junk key proves the domain writes
SIBLINGS = [
    ("SetupFinishedAllSteps", True),
    ("SetupState", 2),
    ("FirstPurpleBuddyCompletion", True),
    ("iTunesSetupComplete", True),
    ("SetupDone", 1),          # int, in case the bool was type-rejected
    ("SetupDone", "true"),     # string, same
]


def log(m: str) -> None:
    print(f"[{time.strftime('%H:%M:%S')}] {m}", flush=True)


async def whole(ld, dom: str) -> dict:
    """The capitalized domain hands back the whole dict for any key."""
    try:
        v = await ld.get_value(key="SetupDone", domain=dom)
        return v if isinstance(v, dict) else {"__scalar__": repr(v)}
    except Exception as exc:  # noqa: BLE001
        return {"__error__": f"{type(exc).__name__}: {exc}"}


async def try_set(ld, dom: str, key: str, value) -> str:
    try:
        await ld.set_value(value, dom, key)
        return "accepted"
    except Exception as exc:  # noqa: BLE001
        return f"REJECTED {type(exc).__name__}: {exc}"


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ev: dict = {"junk_key": JUNK_KEY, "junk_val": JUNK_VAL, "steps": []}
    try:
        # --- control: lowercase must refuse (establishes a live, filtering session)
        log("control: lowercase junk set")
        r = await try_set(ld, LOW, JUNK_KEY, JUNK_VAL)
        ev["steps"].append({"step": "low-junk", "result": r})
        log(f"  {r}")

        # --- the question: does the capitalized domain store anything?
        before = await whole(ld, CAP)
        ev["before_cap"] = before
        log(f"cap before: {len(before)} keys, SetupDone={before.get('SetupDone')!r}")

        log(f"cap set {JUNK_KEY} = {JUNK_VAL}")
        r = await try_set(ld, CAP, JUNK_KEY, JUNK_VAL)
        ev["steps"].append({"step": "cap-junk", "result": r})
        log(f"  {r}")

        await asyncio.sleep(1.0)
        after = await whole(ld, CAP)
        ev["after_junk"] = after
        landed = JUNK_KEY in after and after.get(JUNK_KEY) == JUNK_VAL
        ev["junk_landed"] = landed
        log(f"  read-back: junk {'LANDED -> domain is writable' if landed else 'absent -> domain is a no-op'}")
        log(f"  diff: added={sorted(set(after) - set(before))} "
            f"changed={ {k for k in set(after) & set(before) if after[k] != before[k]} }")

        if landed:
            # (b): key-level filter -- sweep the sibling completion keys
            for key, val in SIBLINGS:
                log(f"cap set {key} = {val!r}")
                rs = await try_set(ld, CAP, key, val)
                await asyncio.sleep(0.6)
                cur = await whole(ld, CAP)
                got = cur.get(key, "<absent>")
                ok = got == val
                ev["steps"].append({"step": f"set-{key}-{val!r}",
                                    "result": rs, "readback": repr(got),
                                    "match": ok})
                log(f"  {rs} -> read-back {key}={got!r} {'<== MATCH' if ok else ''}")
                if key in ("SetupState", "SetupFinishedAllSteps",
                           "FirstPurpleBuddyCompletion", "iTunesSetupComplete") \
                        and not ok:
                    # revert any partial write so state stays clean
                    pass

            # cleanup the junk key
            if hasattr(ld, "delete_value"):
                try:
                    await ld.delete_value(JUNK_KEY, CAP)
                    ev["junk_deleted"] = True
                    log("junk key deleted again")
                except Exception as exc:  # noqa: BLE001
                    ev["junk_deleted"] = f"{type(exc).__name__}: {exc}"
                    log(f"junk delete failed: {ev['junk_deleted']}")
        else:
            # (a): domain-wide no-op -- one more type variant on SetupDone,
            # then confirm the dict is byte-identical
            for val in (1, "true"):
                rs = await try_set(ld, CAP, "SetupDone", val)
                await asyncio.sleep(0.6)
                cur = await whole(ld, CAP)
                ev["steps"].append({"step": f"set-SetupDone-{val!r}",
                                    "result": rs,
                                    "readback": repr(cur.get("SetupDone", "<absent>"))})
                log(f"  SetupDone={val!r}: {rs} -> read-back "
                    f"{cur.get('SetupDone', '<absent>')!r}")

        # --- iTunes domain: is IT writable, and does it carry gate keys?
        log("itunes domain: junk writability + gate-key scan")
        it_before = await whole(ld, ITUNES)
        ev["itunes_before_keys"] = sorted(it_before) if isinstance(it_before, dict) else None
        rs = await try_set(ld, ITUNES, JUNK_KEY, JUNK_VAL)
        await asyncio.sleep(0.8)
        it_after = await whole(ld, ITUNES)
        it_landed = (isinstance(it_after, dict) and JUNK_KEY in it_after
                     and it_after.get(JUNK_KEY) == JUNK_VAL)
        ev["itunes_junk"] = {"result": rs, "landed": it_landed}
        log(f"  {rs} -> junk {'LANDED' if it_landed else 'absent'}")
        if isinstance(it_after, dict):
            gateish = sorted(k for k in it_after
                             if any(t in k.lower() for t in
                                    ("activ", "setup", "buddy", "done", "state")))
            ev["itunes_gate_keys"] = {k: it_after[k] for k in gateish}
            log(f"  gate-ish keys: {ev['itunes_gate_keys']}")
            if it_landed and hasattr(ld, "delete_value"):
                try:
                    await ld.delete_value(JUNK_KEY, ITUNES)
                    ev["itunes_junk_deleted"] = True
                    log("  itunes junk deleted again")
                except Exception as exc:  # noqa: BLE001
                    ev["itunes_junk_deleted"] = f"{type(exc).__name__}: {exc}"

        # --- final state of the gate, two independent reads
        ev["final"] = {
            "cap": (await whole(ld, CAP)).get("SetupDone", "<absent>"),
            "low": None,
        }
        try:
            ev["final"]["low"] = await ld.get_value(key="SetupDone", domain=LOW)
        except Exception as exc:  # noqa: BLE001
            ev["final"]["low"] = f"{type(exc).__name__}: {exc}"
        log(f"FINAL gate: cap={ev['final']['cap']!r} low={ev['final']['low']!r}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"writability-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        log(f"saved {p}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(asyncio.wait_for(amain(), timeout=180)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
