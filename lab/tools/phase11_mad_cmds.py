"""Phase 11 — live probe of MAD's unexamined commands: StateRequest,
LockStateRequest, GetActivationLockStateRequest (read-only face).

Each command gets: (a) empty value, (b) a minimal option dict. Missing-key
errors reveal required schema; a successful GET returns state. MAD sanity
before/after. No DeactivateRequest (destructive).

Evidence: lab/logs/phase11_mad_cmds.txt
"""
from __future__ import annotations

import asyncio
import datetime as dt
import pathlib
import time
import warnings

warnings.filterwarnings("ignore")

from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.mobile_activation import MobileActivationService

SERIAL = "00008101-001A20C201FA001E"
LOG = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\phase11_mad_cmds.txt")
lines: list[str] = []


def log(s: str) -> None:
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8")


def fmt(obj) -> str:
    if isinstance(obj, dict):
        return repr({k: obj[k] for k in list(obj)[:10]})[:500]
    return repr(obj)[:500]


async def main() -> int:
    log(f"phase 11 mad cmds {dt.datetime.now().isoformat(timespec='seconds')}")
    d = await create_using_usbmux(serial=SERIAL)

    ma = MobileActivationService(d)

    async def send(cmd: str, val) -> None:
        try:
            r = await asyncio.wait_for(ma.send_command(cmd, val), timeout=12)
            log(f"  {cmd} val={val!r}: {fmt(r)}")
        except Exception as e:  # noqa: BLE001
            log(f"  {cmd} val={val!r}: {type(e).__name__}: {str(e)[:300]}")

    try:
        r = await asyncio.wait_for(ma.send_command("GetActivationStateRequest", ""), timeout=10)
        log(f"baseline GetActivationState: {fmt(r)}")
    except Exception as e:  # noqa: BLE001
        log(f"baseline: {type(e).__name__}: {e}")

    log("=== StateRequest ===")
    await send("StateRequest", "")
    await send("StateRequest", {})
    await send("StateRequest", {"State": "Activated"})

    log("=== LockStateRequest ===")
    await send("LockStateRequest", "")
    await send("LockStateRequest", {})
    await send("LockStateRequest", {"LockState": False})

    log("=== GetActivationLockStateRequest ===")
    await send("GetActivationLockStateRequest", "")

    log("=== VersionInfoRequest / SessionInfoRequest / SkipNetworkRequest ===")
    await send("VersionInfoRequest", "")
    await send("SessionInfoRequest", "")
    await send("SkipNetworkRequest", "")

    log("=== FactoryActivation option face (read-only attempt) ===")
    await send("CreateActivationInfoRequest", {"Options": {"FactoryActivation": True}})

    try:
        r = await asyncio.wait_for(ma.send_command("GetActivationStateRequest", ""), timeout=10)
        log(f"final GetActivationState: {fmt(r)}")
    except Exception as e:  # noqa: BLE001
        log(f"final: {type(e).__name__}: {e}")

    log("done")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
