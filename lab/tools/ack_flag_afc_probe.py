"""Does the AFC content-write gate trust `ActivationStateAcknowledged`?

The earlier flag-flip test set the acknowledged flag and tried three lockdown
services, but not an AFC content write. This closes that gap: set the flag,
then attempt the exact write opcode the matrix used, on a fresh AFC session.
Restores the flag afterwards. No payload is installed; the write is 7 bytes.
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402
from afc_gate_probe import MODE, OP, cstr, fresh  # noqa: E402


async def read(ld, key):
    try:
        return await asyncio.wait_for(ld.get_value(key=key), timeout=8)
    except Exception as e:  # noqa: BLE001
        return f"<{type(e).__name__}: {e}>"


async def write_test(raw):
    out = {}
    r = await raw.op(OP["FILE_OPEN"], struct.pack("<Q", MODE["w"]) + cstr("/Downloads/ack-gate.bin"))
    out["open_status"] = r["status"]
    if r["status"] != 0 or len(r["data"]) < 8:
        return out
    handle = struct.unpack("<Q", r["data"][:8])[0]
    w = await raw.op(OP["WRITE"], struct.pack("<Q", handle) + b"ACKGATE", 48)
    out["write_status"] = w["status"]
    try:
        c = await raw.op(OP["FILE_CLOSE"], struct.pack("<Q", handle))
        out["close_status"] = c["status"]
    except Exception as e:  # noqa: BLE001
        out["close_error"] = f"{type(e).__name__}: {e}"
    return out


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    ld = await create_using_usbmux()
    rows = []
    try:
        before = {
            "ActivationState": await read(ld, "ActivationState"),
            "ActivationStateAcknowledged": await read(ld, "ActivationStateAcknowledged"),
            "BrickState": await read(ld, "BrickState"),
        }
        print(f"[*] before: {before}")

        print("[*] setting ActivationStateAcknowledged=true")
        await ld.set_value(True, key="ActivationStateAcknowledged")
        after_set = {
            "ActivationState": await read(ld, "ActivationState"),
            "ActivationStateAcknowledged": await read(ld, "ActivationStateAcknowledged"),
            "BrickState": await read(ld, "BrickState"),
        }
        print(f"[*] after set: {after_set}")

        print("[*] AFC content write with acknowledged=true")
        try:
            result = await fresh("com.apple.afc", write_test, timeout=20)
        except Exception as e:  # noqa: BLE001
            result = {"exception": f"{type(e).__name__}: {e}"}
        print(f"[*] AFC result: {result}")
        rows.append({"phase": "ack-true", "afc": result})

        after_write = {
            "ActivationState": await read(ld, "ActivationState"),
            "ActivationStateAcknowledged": await read(ld, "ActivationStateAcknowledged"),
            "BrickState": await read(ld, "BrickState"),
        }
        print(f"[*] after write: {after_write}")

        original = before.get("ActivationStateAcknowledged")
        print(f"[*] restoring acknowledged={original!r}")
        try:
            await ld.set_value(original if isinstance(original, bool) else False,
                               key="ActivationStateAcknowledged")
        except Exception as e:  # noqa: BLE001
            print(f"[!] restore failed: {type(e).__name__}: {e}")

        final = {
            "ActivationState": await read(ld, "ActivationState"),
            "ActivationStateAcknowledged": await read(ld, "ActivationStateAcknowledged"),
            "BrickState": await read(ld, "BrickState"),
        }
        print(f"[*] final: {final}")

        C.ensure_dirs()
        out = C.SNAPSHOTS / f"ack-flag-afc-{C.stamp()}.json"
        out.write_text(json.dumps({"before": before, "after_set": after_set,
                                   "after_write": after_write, "final": final,
                                   "rows": rows}, indent=2, default=str), encoding="utf-8")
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
