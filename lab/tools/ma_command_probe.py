"""Enumerate mobileactivationd commands and lockdown activation keys on the live device.

Read-only except for two documented, reversible lockdown flags
(ActivationStateAcknowledged, and attempts at ActivationState/BrickState which the
daemon is expected to refuse). State is re-read after every step, and any change is
reported loudly.

Usage:
    python lab/tools/ma_command_probe.py
    python lab/tools/ma_command_probe.py --allow-set
"""
from __future__ import annotations

import argparse
import asyncio
import json
import os
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

# Names that appear in public activation code, older iOS versions, or Apple's
# private MobileActivation framework. Unknown ones should answer
# "Received unknown command".
COMMANDS = [
    "GetActivationStateRequest",
    "CreateTunnel1SessionInfoRequest",
    "CreateTunnel1ActivationInfoRequest",
    "HandleActivationInfoRequest",
    "HandleActivationInfoWithSessionRequest",
    "DeactivateRequest",
    "ActivateRequest",
    "GetActivationRandomnessRequest",
    "GetTicketRequest",
    "GetBasebandTicketRequest",
    "GetActivationLockStatusRequest",
    "GetActivationRecordRequest",
    "SetActivationStateRequest",
    "ClearActivationLockRequest",
    "GetUCRTRequest",
    "SetUCRTRequest",
    "GetAccountTokenRequest",
    "GetDeviceInfoRequest",
    "GetFairPlayInfoRequest",
    "GetSEPNonceRequest",
    "CreateActivationInfoRequest",
    "CreateActivationInfoWithSessionRequest",
    "GetSessionInfoRequest",
    "HandleSessionRequest",
    "UnbrickRequest",
    "GetBrickStateRequest",
    "GetActivationInfoRequest",
    "SetActivationInfoRequest",
]

SET_KEYS = [
    ("ActivationStateAcknowledged", True),
    ("ActivationState", "Activated"),
    ("BrickState", False),
]


async def state(ld):
    try:
        return await ld.get_value(key="ActivationState")
    except Exception as e:  # noqa: BLE001
        return f"<error {type(e).__name__}: {e}>"


async def ma_send(ld, command: str, value=None):
    from pymobiledevice3.services.mobile_activation import MobileActivationService

    svc = MobileActivationService(ld)
    if value is None:
        return await svc.send_command(command)
    return await svc.send_command(command, value)


async def amain(args) -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    rows = []
    ld = await create_using_usbmux(serial=os.environ.get("DEVICE_UDID"))
    try:
        before = await state(ld)
        print(f"[*] initial ActivationState = {before!r}")

        print("\n== mobileactivationd command surface ==")
        for cmd in COMMANDS:
            try:
                resp = await asyncio.wait_for(ma_send(ld, cmd), timeout=8)
                err = resp.get("Error") if isinstance(resp, dict) else None
                keys = sorted(resp.keys()) if isinstance(resp, dict) else type(resp).__name__
                print(f"  {cmd:<44} keys={keys} error={err!r}")
                rows.append({"probe": "command", "command": cmd, "keys": keys, "error": str(err)})
            except Exception as e:  # noqa: BLE001
                text = f"{type(e).__name__}: {e}"
                print(f"  {cmd:<44} EXC {text}")
                rows.append({"probe": "command", "command": cmd, "exception": text})

        after_commands = await state(ld)
        print(f"[*] state after command sweep = {after_commands!r}")

        if args.allow_set:
            print("\n== lockdown SetValue on activation keys ==")
            for key, value in SET_KEYS:
                try:
                    await asyncio.wait_for(ld.set_value(value, key=key), timeout=8)
                    readback = await asyncio.wait_for(ld.get_value(key=key), timeout=8)
                    entry = {"probe": "set", "key": key, "readback": str(readback)[:160]}
                    print(f"  SET {key:<32} -> {readback!r}")
                except Exception as e:  # noqa: BLE001
                    entry = {"probe": "set", "key": key, "exception": f"{type(e).__name__}: {e}"}
                    print(f"  SET {key:<32} EXC {type(e).__name__}: {e}")
                entry["state"] = await state(ld)
                rows.append(entry)

            # Restore if anything actually moved. On a correct build all three
            # SetValue calls are refused and these are no-ops.
            restore = {"probe": "restore", "initial_state": before}
            for key, value in (("ActivationState", "Unactivated"), ("BrickState", True)):
                try:
                    await asyncio.wait_for(ld.set_value(value, key=key), timeout=8)
                    restore[key] = "set"
                except Exception as e:  # noqa: BLE001
                    restore[key] = f"{type(e).__name__}: {e}"
            restore["state"] = await state(ld)
            rows.append(restore)
            print(f"  RESTORE -> {restore.get('state')!r}")

        final = await state(ld)
        print(f"[*] final ActivationState = {final!r}")
        out = C.SNAPSHOTS / f"ma-command-{C.stamp()}.json"
        out.write_text(json.dumps({"initial": before, "final": final, "rows": rows}, indent=2, default=str),
                       encoding="utf-8")
        print(f"[*] evidence: {out}")
    finally:
        try:
            await ld.close()
        except Exception:
            pass
    return 0


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="mobileactivationd command/state probe")
    ap.add_argument("--allow-set", action="store_true",
                    help="also try lockdown SetValue on activation keys (reversible flags)")
    args = ap.parse_args()
    return asyncio.run(amain(args))


if __name__ == "__main__":
    raise SystemExit(main())
