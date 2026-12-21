"""Read the mobileactivationd data-ark keys that gate the 2 s recheck.

Keys of interest:
  EnforceValidActivationRecord  - arms the recheck (must be absent/false)
  TemporalActivationRecord      - record used when ActivationState=FactoryActivated
  ActivationState / BrickState / LastActivated / ActivationStateAcknowledged
  EnhancedActivationValidationBootSessionUUID

Also attempts SetValue(False) on EnforceValidActivationRecord so a later
GetValue can distinguish "absent" from "present false" (readback path).
No destructive writes; nothing is armed.

Evidence: lab/snapshots/ma-ark-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

KEYS = [
    "ActivationState",
    "BrickState",
    "ActivationStateAcknowledged",
    "LastActivated",
    "EnforceValidActivationRecord",
    "TemporalActivationRecord",
    "EnhancedActivationValidationBootSessionUUID",
    "UniqueDeviceCertificate",
    "UCRT",
    "PCRTToken",
]


async def read(ld, key):
    try:
        v = await asyncio.wait_for(ld.get_value(key=key), timeout=8)
        if isinstance(v, bytes):
            return {"type": "bytes", "len": len(v), "sha256": C.sha256(v)}
        return v
    except Exception as e:  # noqa: BLE001
        return {"error": f"{type(e).__name__}: {e}"}


async def amain() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    ld = await create_using_usbmux()
    snap = {"started": C.now_iso(), "before": {}, "after_set_false": {}, "final": {}}
    try:
        for k in KEYS:
            snap["before"][k] = await read(ld, k)
            print(f"{k:<48} {snap['before'][k]!r}")

        print("\n[*] SetValue EnforceValidActivationRecord=False")
        try:
            await asyncio.wait_for(
                ld.set_value(False, key="EnforceValidActivationRecord"), timeout=8)
            snap["set_false"] = "accepted"
        except Exception as e:  # noqa: BLE001
            snap["set_false"] = f"{type(e).__name__}: {e}"
        print("   ->", snap["set_false"])

        for k in ("EnforceValidActivationRecord", "ActivationState", "BrickState"):
            snap["after_set_false"][k] = await read(ld, k)
            print(f"{k:<48} {snap['after_set_false'][k]!r}")

        snap["final"] = {k: await read(ld, k) for k in KEYS}
        out = C.SNAPSHOTS / f"ma-ark-{C.stamp()}.json"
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
