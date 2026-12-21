"""LIVE RemoveValue probe on the canonical purplebuddy gate keys.

Static: handle_remove_value (0x10001ec8c) gates on attr 2/3/1; SetupDone is
registered types 3+4 -> expect RemoveProhibited. Test it anyway, plus:
  - control: set+remove Xe0nWritabilityProbe (proves remove works at all)
  - readback whole caps dict after each removal
  - SetupFinishedAllSteps removal
Evidence: lab/snapshots/remove-probe-<stamp>.json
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

def log(m): print(f"[{time.strftime('%H:%M:%S')}] {m}", flush=True)

async def try_get(ld, key, domain):
    try:
        return await ld.get_value(key=key, domain=domain)
    except Exception as exc:  # noqa: BLE001
        return f"{type(exc).__name__}: {exc}"

async def try_set(ld, val, key, domain):
    try:
        r = await ld.set_value(val, key=key, domain=domain)
        return {"ok": True, "resp": r}
    except Exception as exc:  # noqa: BLE001
        return {"ok": False, "error": f"{type(exc).__name__}: {exc}"}

async def try_rem(ld, key, domain):
    try:
        r = await ld.remove_value(key=key, domain=domain)
        return {"ok": True, "resp": r}
    except Exception as exc:  # noqa: BLE001
        return {"ok": False, "error": f"{type(exc).__name__}: {exc}"}

async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ev: dict = {}
    try:
        ev["baseline"] = {
            "SetupDone": await try_get(ld, "SetupDone", CANON),
            "SetupFinishedAllSteps": await try_get(ld, "SetupFinishedAllSteps", CANON),
            "caps_keys": (lambda c: sorted(c) if isinstance(c, dict) else c)(
                await try_get(ld, None, CAPS)),
            "ActivationState": await try_get(ld, "ActivationState", None),
        }
        log(f"baseline SetupDone={ev['baseline']['SetupDone']!r} "
            f"SFA={ev['baseline']['SetupFinishedAllSteps']!r} "
            f"act={ev['baseline']['ActivationState']!r}")

        # control: writable key set -> remove -> readback -> restore
        ev["ctrl_set"] = await try_set(ld, True, CTRL, CANON)
        ev["ctrl_after_set"] = await try_get(ld, CTRL, CANON)
        ev["ctrl_remove"] = await try_rem(ld, CTRL, CANON)
        ev["ctrl_after_remove"] = await try_get(ld, CTRL, CANON)
        log(f"ctrl set={ev['ctrl_set']} rm={ev['ctrl_remove']} "
            f"readback={ev['ctrl_after_remove']!r}")
        if ev["ctrl_after_remove"] != "MissingValueError: ..." :
            ev["ctrl_restore"] = await try_set(ld, True, CTRL, CANON)

        # gate key: SetupDone
        ev["sd_remove"] = await try_rem(ld, "SetupDone", CANON)
        log(f"SetupDone remove = {ev['sd_remove']}")
        await asyncio.sleep(0.5)
        ev["sd_readback"] = await try_get(ld, "SetupDone", CANON)
        caps = await try_get(ld, None, CAPS)
        ev["caps_after_sd"] = sorted(caps) if isinstance(caps, dict) else caps
        ev["caps_sd_value"] = caps.get("SetupDone") if isinstance(caps, dict) else None
        log(f"SetupDone readback={ev['sd_readback']!r} caps_sd={ev['caps_sd_value']!r}")

        # gate key: SetupFinishedAllSteps
        ev["sfa_remove"] = await try_rem(ld, "SetupFinishedAllSteps", CANON)
        log(f"SFA remove = {ev['sfa_remove']}")
        await asyncio.sleep(0.5)
        ev["sfa_readback"] = await try_get(ld, "SetupFinishedAllSteps", CANON)
        caps2 = await try_get(ld, None, CAPS)
        ev["caps_after_sfa"] = sorted(caps2) if isinstance(caps2, dict) else caps2
        log(f"SFA readback={ev['sfa_readback']!r}")

        ev["final"] = {
            "SetupDone": await try_get(ld, "SetupDone", CANON),
            "SetupFinishedAllSteps": await try_get(ld, "SetupFinishedAllSteps", CANON),
            "SetupState": await try_get(ld, "SetupState", CANON),
            "ActivationState": await try_get(ld, "ActivationState", None),
            "BrickState": await try_get(ld, "BrickState", None),
        }
        log(f"final: {ev['final']}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"remove-probe-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        log(f"saved {p}")
    return 0

if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(asyncio.wait_for(amain(), timeout=180)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
