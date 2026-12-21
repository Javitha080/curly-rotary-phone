"""Focused retry of the one anomalous name from the second sweep.

`HactivateRequest` timed out while every other unknown name returned
"Received unknown command". Retry it alone with a longer deadline, then try
the plausible value shapes. State is read before and after every attempt.
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parents[2]
NOTES = ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

CASES = [
    ("no value", None),
    ("empty dict", {}),
    ("Value={}", {"Value": {}}),
    ("Value={Hactivation:true}", {"Value": {"Hactivation": True}}),
    ("Value={EnableHactivation:true}", {"Value": {"EnableHactivation": True}}),
    ("Value='Activated'", {"Value": "Activated"}),
]


async def state(ld) -> str:
    try:
        return (await act.command(ld, "GetActivationStateRequest"))["Value"]
    except Exception as e:  # noqa: BLE001
        return f"<{type(e).__name__}: {e}>"


async def send(ld, payload):
    from pymobiledevice3.services.mobile_activation import MobileActivationService
    svc = MobileActivationService(ld)
    return await svc.send_command("HactivateRequest", payload)


async def main() -> int:
    rows = []
    ld = await act.connect()
    try:
        print(f"[*] initial state: {await state(ld)}")
        for label, payload in CASES:
            print(f"\n== {label} ==")
            try:
                if payload is None:
                    resp = await asyncio.wait_for(send(ld, None), timeout=20)
                else:
                    resp = await asyncio.wait_for(send(ld, payload), timeout=20)
                print(f"  response: {resp!r}")
                rows.append({"case": label, "response": resp})
            except Exception as e:  # noqa: BLE001
                print(f"  EXC {type(e).__name__}: {e}")
                rows.append({"case": label, "exception": f"{type(e).__name__}: {e}"})
            current = await state(ld)
            print(f"  state: {current}")
            rows.append({"case": label, "state": current})
            if current != "Unactivated":
                print("[!] STATE CHANGED - stopping")
                break
        out = C.SNAPSHOTS / f"hactivate-request-{C.stamp()}.json"
        out.write_text(json.dumps(rows, indent=2, default=str), encoding="utf-8")
        print(f"[*] evidence: {out}")
    finally:
        try:
            await ld.close()
        except Exception:
            pass
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
