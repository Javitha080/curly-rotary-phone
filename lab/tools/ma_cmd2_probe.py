"""Probe the 13 never-probed mobileactivationd commands (read-only surface).

From the CFConstantString vocabulary (mad_binds.txt). Store*/Delete* and
WriteLogBridgeOS* are deliberately excluded (writes). CopySplunk* first:
they may return the daemon's own logs (DeviceType description with the
live should_hactivate value).

State (ActivationState/BrickState) is read before and after; any change is
reported loudly.
"""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")

COMMANDS = [
    "CopySplunkLogsRequest",
    "CopySplunkDailyStatsRequest",
    "CopySplunkDeviceIdentifiersRequest",
    "GetActivationLockStateRequest",
    "GetUCRTVersionInfoRequest",
    "GetUCRTDEPEnrollmentStateRequest",
    "CopyUCRTRequest",
    "CopyDCRTRequest",
    "CreateBAAInfoRequest",
    "CreateVMHostKeyAttestationRequest",
    "CopyVMHostCertificateRequest",
    "GetUCRTRequest",
    "GetDeviceInfoRequest",
]


async def state(ld):
    out = {}
    for k in ("ActivationState", "BrickState"):
        try:
            out[k] = await ld.get_value(key=k)
        except Exception as e:  # noqa: BLE001
            out[k] = f"<{type(e).__name__}>"
    return out


async def ma_send(ld, command: str, value=None):
    from pymobiledevice3.services.mobile_activation import MobileActivationService

    svc = MobileActivationService(ld)
    if value is None:
        return await svc.send_command(command)
    return await svc.send_command(command, value)


def summarize(resp):
    if not isinstance(resp, dict):
        return type(resp).__name__
    parts = []
    for k, v in resp.items():
        if k == "Error":
            parts.append(f"Error={str(v)[:120]!r}")
        else:
            s = repr(v)
            parts.append(f"{k}={s[:400]}")
    return "; ".join(parts)


async def amain() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    rows = []
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    try:
        before = await state(ld)
        print(f"[*] before: {before}")

        for cmd in COMMANDS:
            for payload in (None, {"Options": {}}):
                label = cmd if payload is None else cmd + " +Options"
                try:
                    resp = await asyncio.wait_for(ma_send(ld, cmd, payload), timeout=12)
                    line = summarize(resp)
                    print(f"  {label:<52} {line}")
                    rows.append({"cmd": label, "resp": str(resp)[:4000]})
                except Exception as e:  # noqa: BLE001
                    print(f"  {label:<52} EXC {type(e).__name__}: {e}")
                    rows.append({"cmd": label, "exc": f"{type(e).__name__}: {e}"})
                if payload is not None:
                    break

        after = await state(ld)
        print(f"[*] after:  {after}")
        if after != before:
            print("[!] STATE CHANGED")
        out = C.SNAPSHOTS / f"ma-cmd2-{C.stamp()}.json"
        out.write_text(json.dumps({"before": before, "after": after, "rows": rows},
                                  indent=2, default=str), encoding="utf-8")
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
