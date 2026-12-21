"""Try every state-changing lever the reachable daemons expose.

Reads ActivationState/BrickState/BootSessionID, attempts lockdownd SetValue on
BrickState and ActivationState, sends DeactivateRequest and
CreateActivationInfoRequest through mobileactivationd, and re-reads state after
each step. Any accepted write is a live state change and gets full attention.

Evidence: lab/snapshots/ma-state-levers-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402


async def read_state(ld: "object") -> dict:
    out = {}
    for k in ("ActivationState", "BrickState", "BootSessionID"):
        try:
            out[k] = await ld.get_value(key=k)
        except Exception as exc:  # noqa: BLE001
            out[k] = f"<{type(exc).__name__}: {exc}>"
    return out


async def amain() -> int:
    C.ensure_dirs()
    ld = await act.connect()
    snap: dict = {"started": C.now_iso(), "steps": []}
    try:
        snap["initial"] = await read_state(ld)
        print("initial:", snap["initial"])

        for key, value in (("BrickState", False), ("ActivationState", "Activated")):
            try:
                await ld.set_value(value, key=key)
                res = "accepted"
            except Exception as exc:  # noqa: BLE001
                res = f"{type(exc).__name__}: {exc}"
            after = await read_state(ld)
            snap["steps"].append({"step": f"set_value {key}={value!r}", "result": res, "after": after})
            print(f"set {key}={value!r}: {res}  -> {after}")

        for label, payload in (
            ("DeactivateRequest", {"Command": "DeactivateRequest"}),
            ("DeactivateRequest+session", {"Command": "DeactivateRequest", "Value": {}}),
            ("CreateActivationInfoRequest", {"Command": "CreateActivationInfoRequest"}),
            ("GetActivationStateRequest", {"Command": "GetActivationStateRequest"}),
        ):
            try:
                result = await act.send(ld, payload)
                innermost = act.innermost(result)
                keys = sorted(result) if isinstance(result, dict) else None
            except Exception as exc:  # noqa: BLE001
                result, innermost, keys = None, f"{type(exc).__name__}: {exc}", None
            after = await read_state(ld)
            snap["steps"].append({"step": label, "result_keys": keys, "innermost": innermost,
                                  "after": after,
                                  "raw": str(result)[:800] if result is not None else None})
            print(f"{label}: {innermost}  keys={keys}  -> {after}")
        snap["final"] = await read_state(ld)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    path = C.SNAPSHOTS / f"ma-state-levers-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
