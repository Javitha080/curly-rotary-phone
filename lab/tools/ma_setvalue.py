"""Is any lockdownd SetValue actually persisted pre-activation?

Writes DeviceName (harmless), reconnects on a fresh client, and reads it back.
Then sets ActivationState/BrickState, reconnects, and reads those back. This
separates 'write accepted and stored' from 'write silently dropped' and
'stored but overridden by mobileactivationd'.

Evidence: lab/snapshots/ma-setvalue-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402


async def read_keys(ld, keys):
    out = {}
    for k in keys:
        try:
            out[k] = await ld.get_value(key=k)
        except Exception as exc:  # noqa: BLE001
            out[k] = f"<{type(exc).__name__}: {exc}>"
    return out


async def amain() -> int:
    C.ensure_dirs()
    snap: dict = {"started": C.now_iso(), "steps": []}
    keys = ("DeviceName", "ActivationState", "BrickState")

    ld = await create_using_usbmux()
    try:
        snap["initial"] = await read_keys(ld, keys)
        for key, val in (("DeviceName", "lab-probe"), ("ActivationState", "Activated"),
                         ("BrickState", False)):
            try:
                await ld.set_value(val, key=key)
                res = "accepted"
            except Exception as exc:  # noqa: BLE001
                res = f"{type(exc).__name__}: {exc}"
            snap["steps"].append({"set": key, "value": val, "result": res})
            print(f"set {key}={val!r}: {res}")
    finally:
        await ld.close()

    ld2 = await create_using_usbmux()
    try:
        snap["after_reconnect"] = await read_keys(ld2, keys)
        print("after reconnect:", snap["after_reconnect"])
        if snap["after_reconnect"].get("DeviceName") == "lab-probe":
            await ld2.set_value(snap["initial"]["DeviceName"], key="DeviceName")
            snap["restored_device_name"] = True
    finally:
        await ld2.close()

    ld3 = await create_using_usbmux()
    try:
        snap["after_restore"] = await read_keys(ld3, keys)
    finally:
        await ld3.close()
    path = C.SNAPSHOTS / f"ma-setvalue-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
