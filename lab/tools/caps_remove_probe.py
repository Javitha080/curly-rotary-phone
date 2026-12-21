"""CAPS-domain RemoveValue discriminator (+ gate removal if it lands).

Earlier CANON remove of a writable probe key returned success but the key
was still readable -- possibly a flush race (no sleep) or a silent no-op.
This probe separates those, then tests whether the CAPITALIZED whole-dict
domain routes RemoveValue into the shared purplebuddy store.

Steps (each with settle + readback):
 1. CANON set probe -> read            (control: set works)
 2. CANON remove probe -> read         (effective? or accepted-but-persisted)
 3. re-set probe if missing -> read
 4. CAPS remove probe -> read CANON probe + CAPS dict membership
 5. if probe gone from shared store: CAPS remove SetupDone -> read back
    + attempt CANON set SetupDone=True (attrs are static, expect SetProhibited)
 6. cleanup: restore probe=True if missing
 7. final gate state
Snapshot: lab/snapshots/caps-remove-<stamp>.json
"""
from __future__ import annotations
import os

import asyncio, json, pathlib, sys, time, traceback
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402
from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
CANON = "com.apple.purplebuddy"
CAPS = "com.apple.PurpleBuddy"
CTRL = "Xe0nWritabilityProbe"
SETTLE = 0.7


def log(m): print(f"[{time.strftime('%H:%M:%S')}] {m}", flush=True)


async def get(ld, key, domain):
    try:
        return await ld.get_value(key=key, domain=domain)
    except Exception as exc:  # noqa: BLE001
        return f"{type(exc).__name__}: {exc}"


async def setv(ld, val, key, domain):
    try:
        return {"ok": True, "resp": await ld.set_value(val, key=key, domain=domain)}
    except Exception as exc:  # noqa: BLE001
        return {"ok": False, "error": f"{type(exc).__name__}: {exc}"}


async def rem(ld, key, domain):
    try:
        return {"ok": True, "resp": await ld.remove_value(key=key, domain=domain)}
    except Exception as exc:  # noqa: BLE001
        return {"ok": False, "error": f"{type(exc).__name__}: {exc}"}


def missing(v) -> bool:
    return isinstance(v, str) and v.startswith("Missing")


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ev: dict = {}
    try:
        ev["base_probe"] = await get(ld, CTRL, CANON)
        ev["base_sd"] = await get(ld, "SetupDone", CANON)
        log(f"baseline probe={ev['base_probe']!r} SetupDone={ev['base_sd']!r}")

        # 1. control set
        ev["c1_set"] = await setv(ld, True, CTRL, CANON)
        await asyncio.sleep(SETTLE)
        ev["c1_read"] = await get(ld, CTRL, CANON)
        log(f"1 set={ev['c1_set']['ok']} read={ev['c1_read']!r}")

        # 2. CANON remove WITH settle (earlier probe had none)
        ev["c2_rem"] = await rem(ld, CTRL, CANON)
        await asyncio.sleep(SETTLE)
        ev["c2_read"] = await get(ld, CTRL, CANON)
        log(f"2 canon-remove ok={ev['c2_rem'].get('ok')} err={ev['c2_rem'].get('error')} "
            f"read={ev['c2_read']!r}")

        # 3. re-arm if step 2 actually deleted it
        if missing(ev["c2_read"]):
            ev["c3_set"] = await setv(ld, True, CTRL, CANON)
            await asyncio.sleep(SETTLE)
        ev["c3_read"] = await get(ld, CTRL, CANON)
        log(f"3 re-arm read={ev['c3_read']!r}")

        # 4. CAPS remove probe -> does it hit the shared store?
        ev["c4_rem"] = await rem(ld, CTRL, CAPS)
        await asyncio.sleep(SETTLE)
        ev["c4_read_canon"] = await get(ld, CTRL, CANON)
        caps = await get(ld, None, CAPS)
        ev["c4_caps_has_probe"] = CTRL in caps if isinstance(caps, dict) else caps
        ev["c4_caps_keys"] = sorted(caps) if isinstance(caps, dict) else caps
        log(f"4 caps-remove ok={ev['c4_rem'].get('ok')} err={ev['c4_rem'].get('error')} "
            f"canon_read={ev['c4_read_canon']!r} caps_has={ev['c4_caps_has_probe']!r}")

        canon_gone = missing(ev["c4_read_canon"]) or ev["c4_caps_has_probe"] is False

        # 5. gate removal only if CAPS remove demonstrably deletes shared store
        if canon_gone:
            log("GATE_REMOVE_ARMED: CAPS remove hits shared store")
            ev["c5_sd_rem"] = await rem(ld, "SetupDone", CAPS)
            await asyncio.sleep(SETTLE)
            ev["c5_sd_read"] = await get(ld, "SetupDone", CANON)
            caps2 = await get(ld, None, CAPS)
            ev["c5_caps_sd"] = caps2.get("SetupDone") if isinstance(caps2, dict) else caps2
            ev["c5_caps_keys"] = sorted(caps2) if isinstance(caps2, dict) else caps2
            log(f"5 CAPS-remove SetupDone ok={ev['c5_sd_rem'].get('ok')} "
                f"err={ev['c5_sd_rem'].get('error')} canon={ev['c5_sd_read']!r} "
                f"caps_sd={ev.get('c5_caps_sd')!r}")
            if missing(ev["c5_sd_read"]):
                log("GATE_REMOVED: canonical SetupDone is gone")
                # attrs are statically registered -- expect SetProhibited, record anyway
                ev["c5_set_attempt"] = await setv(ld, True, "SetupDone", CANON)
                log(f"5b canon set SetupDone=True -> {ev['c5_set_attempt']}")
                ev["c5_sd_read2"] = await get(ld, "SetupDone", CANON)
                log(f"5b readback={ev['c5_sd_read2']!r}")
        else:
            log("5 skipped: CAPS remove did not hit shared store")

        # 6. cleanup probe key
        now = await get(ld, CTRL, CANON)
        if missing(now):
            ev["c6_restore"] = await setv(ld, True, CTRL, CANON)
            log(f"6 restored probe={ev['c6_restore']}")
        ev["c6_read"] = await get(ld, CTRL, CANON)

        # 7. final gate state
        ev["final"] = {
            "SetupDone": await get(ld, "SetupDone", CANON),
            "SetupFinishedAllSteps": await get(ld, "SetupFinishedAllSteps", CANON),
            "SetupState": await get(ld, "SetupState", CANON),
            "ActivationState": await get(ld, "ActivationState", None),
            "BrickState": await get(ld, "BrickState", None),
        }
        log(f"final={ev['final']}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"caps-remove-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        log(f"saved {p}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(asyncio.wait_for(amain(), timeout=180)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
