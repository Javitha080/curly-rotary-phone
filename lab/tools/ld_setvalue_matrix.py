"""Map lockdownd SetValue semantics against the activation data-ark keys.

The question: does lockdownd's data-ark write path touch the same store that
mobileactivationd reads (and can it be used to plant TemporalActivationRecord
or flip ActivationState)?

Every SetValue response is captured verbatim (pymobiledevice3 does not always
raise on an Error payload), read back through GetValue, and the value is also
observed through mobileactivationd's own GetActivationStateRequest.

New keys created by this probe are removed; pre-existing keys are restored.
Nothing is armed: EnforceValidActivationRecord is left False, not True.

Evidence: lab/snapshots/ld-setvalue-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402


def flat(v):
    if isinstance(v, bytes):
        return {"type": "bytes", "len": len(v), "sha256": C.sha256(v)}
    if isinstance(v, dict):
        return {k: flat(x) for k, x in v.items()}
    if isinstance(v, list):
        return [flat(x) for x in v]
    return v


async def get(ld, key, domain=None):
    try:
        v = await asyncio.wait_for(ld.get_value(domain=domain, key=key), timeout=8)
        return flat(v)
    except Exception as e:  # noqa: BLE001
        return {"error": f"{type(e).__name__}: {e}"}


async def setv(ld, value, key, domain=None):
    try:
        r = await asyncio.wait_for(
            ld.set_value(value, domain=domain, key=key), timeout=8)
        return {"response": flat(r), "raised": None}
    except Exception as e:  # noqa: BLE001
        return {"response": None, "raised": f"{type(e).__name__}: {e}"}


async def ma_state(ld):
    try:
        from pymobiledevice3.services.mobile_activation import MobileActivationService
        svc = MobileActivationService(ld)
        return flat(await asyncio.wait_for(
            svc.send_command("GetActivationStateRequest"), timeout=10))
    except Exception as e:  # noqa: BLE001
        return {"error": f"{type(e).__name__}: {e}"}


async def rm(ld, key, domain=None):
    try:
        r = await asyncio.wait_for(
            ld.remove_value(domain=domain, key=key), timeout=8)
        return flat(r)
    except Exception as e:  # noqa: BLE001
        return {"error": f"{type(e).__name__}: {e}"}


async def amain() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    ld = await create_using_usbmux()
    snap = {
        "started": C.now_iso(),
        "baseline": {},
        "sets": [],
        "mad_state": {},
        "cleanup": {},
        "final": {},
    }
    try:
        for k in ("ActivationState", "BrickState", "EnforceValidActivationRecord",
                  "TemporalActivationRecord"):
            snap["baseline"][k] = await get(ld, k)
        snap["mad_state"]["baseline"] = await ma_state(ld)

        # 1. protected activation key, default domain
        r = await setv(ld, "Xe0nProbe", "ActivationState")
        rb = await get(ld, "ActivationState")
        snap["sets"].append({"case": "ActivationState default domain",
                             "set": r, "readback": rb,
                             "mad": await ma_state(ld)})

        # 2. same key under the daemon domain name
        r = await setv(ld, "Xe0nProbe", "ActivationState",
                       domain="com.apple.mobileactivationd")
        rb = await get(ld, "ActivationState", domain="com.apple.mobileactivationd")
        snap["sets"].append({"case": "ActivationState domain com.apple.mobileactivationd",
                             "set": r, "readback": rb})

        # 3. BrickState
        r = await setv(ld, False, "BrickState")
        rb = await get(ld, "BrickState")
        snap["sets"].append({"case": "BrickState default domain",
                             "set": r, "readback": rb})

        # 4. data-typed unknown key (record delivery shape)
        r = await setv(ld, b"\x00\x01\x02XE0N", "TemporalActivationRecord")
        rb = await get(ld, "TemporalActivationRecord")
        snap["sets"].append({"case": "TemporalActivationRecord data default domain",
                             "set": r, "readback": rb})

        # 5. arbitrary nested dict, new key
        r = await setv(ld, {"Xe0n": [1, 2, 3]}, "Xe0nProbeDict")
        rb = await get(ld, "Xe0nProbeDict")
        snap["sets"].append({"case": "Xe0nProbeDict default domain",
                             "set": r, "readback": rb})

        print(json.dumps(snap, indent=2, default=str))

        # cleanup: restore ActivationState/BrickState, remove probe keys
        snap["cleanup"]["ActivationState"] = await setv(ld, "Unactivated", "ActivationState")
        snap["cleanup"]["BrickState"] = await setv(ld, True, "BrickState")
        for k in ("TemporalActivationRecord", "Xe0nProbeDict",
                  "EnforceValidActivationRecord"):
            snap["cleanup"][k] = await rm(ld, k)
        for k in ("ActivationState", "BrickState", "EnforceValidActivationRecord",
                  "TemporalActivationRecord", "Xe0nProbeDict"):
            snap["final"][k] = await get(ld, k)
        snap["mad_state"]["final"] = await ma_state(ld)

        out = C.SNAPSHOTS / f"ld-setvalue-{C.stamp()}.json"
        out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
        print(f"[*] evidence: {out}")
    finally:
        try:
            await ld.close()
        except Exception:
            pass
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
