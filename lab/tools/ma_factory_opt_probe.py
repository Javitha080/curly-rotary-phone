"""Read-only probe: dispatcher Options[FactoryActivation] branch on 24B156.

CreateActivationInfoRequest / CreateTunnel1ActivationInfoRequest take a
different internal path when top-level Options[FactoryActivation] boolValue is
true (gate33: 0x1002e5b18 -> createActivationInfoWithCompletionBlock:).
Compare replies with and without the key, and re-read state.
"""
from __future__ import annotations

import asyncio
import json
import os
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

SERVICE = "com.apple.mobileactivationd"
UDID = os.environ.get("DEVICE_UDID")


async def send(payload: dict) -> dict:
    ld = await create_using_usbmux(serial=UDID)
    try:
        async with await ld.start_lockdown_service(SERVICE) as svc:
            return await svc.send_recv_plist(payload)
    except Exception as exc:  # noqa: BLE001
        return {"Error": f"<{type(exc).__name__}: {exc}>"}
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass


async def state() -> dict:
    ld = await create_using_usbmux(serial=UDID)
    try:
        out = {}
        for key in ("ActivationState", "BrickState"):
            try:
                out[key] = await ld.get_value(key=key)
            except Exception as exc:  # noqa: BLE001
                out[key] = f"<{type(exc).__name__}>"
        return out
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass


CASES = [
    ("CreateActivationInfoRequest", None),
    ("CreateActivationInfoRequest", {"FactoryActivation": 1}),
    ("CreateActivationInfoRequest", {"FactoryActivation": 0}),
    ("CreateTunnel1ActivationInfoRequest", None),
    ("CreateTunnel1ActivationInfoRequest", {"FactoryActivation": 1}),
]


async def amain() -> int:
    C.ensure_dirs()
    snap = {"started": C.now_iso(), "initial": await state(), "cases": []}
    print("[*] initial", snap["initial"])
    for cmd, options in CASES:
        payload = {"Command": cmd}
        if options is not None:
            payload["Options"] = options
        result = await send(payload)
        row = {
            "command": cmd,
            "options": options,
            "keys": sorted(result) if isinstance(result, dict) else None,
            "error": str(result.get("Error"))[:800] if isinstance(result, dict) else str(result)[:800],
        }
        snap["cases"].append(row)
        print(f"  {cmd:<38} options={options!s:<24} keys={row['keys']} err={row['error'][:100]!r}")
    snap["after"] = await state()
    print("[*] after", snap["after"])
    path = C.SNAPSHOTS / f"ma-factory-opt-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print("[*] evidence:", path)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
