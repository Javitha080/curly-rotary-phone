"""Enable Developer Mode over the RSD tunnel (amfi .shim.remote, no checkin).

Findings that made this necessary:
  - AmfiService has no RSD_SERVICE_NAME -> CLI requests the plain name -> fails.
  - Even with the shim name, start_lockdown_service (with checkin) gets
    ServiceProhibited from amfi; start_lockdown_service_without_checkin works
    (proven by lab/tools/rsd_sweep.py: 62/62 services start that way).

Stage 1: DeveloperModeStatus check + action 1 (ENABLE) -> device reboots.
Stage 2: wait for usbmux reconnect, rebuild tunnel, action 2 (ACCEPT) answers
         the post-restart prompt, then re-read DeveloperModeStatus.

Evidence: lab/logs/devmode2.txt (overwritten) + lab/logs/rsd_sweep.txt
"""
from __future__ import annotations

import asyncio
import datetime as dt
import pathlib
import sys

from pymobiledevice3.remote import userspace_tunnel

SERIAL = "00008101-001A20C201FA001E"
SHIM = "com.apple.amfi.lockdown.shim.remote"
ACTION_REVEAL, ACTION_ENABLE, ACTION_ACCEPT = 0, 1, 2
LOG = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\devmode2.txt")
lines: list[str] = []


def log(s: str) -> None:
    print(s, flush=True)
    lines.append(f"{dt.datetime.now().strftime('%H:%M:%S')} {s}")
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8")


async def close_quietly(obj) -> None:
    if obj is None:
        return
    fn = getattr(obj, "close", None)
    if callable(fn):
        try:
            r = fn()
            if asyncio.iscoroutine(r):
                await r
        except Exception:
            pass


async def open_rsd(attempts: int = 4, delay: float = 8.0):
    last: Exception | None = None
    for i in range(attempts):
        try:
            return await userspace_tunnel.establish_userspace_rsd(serial=SERIAL)
        except Exception as e:
            last = e
            log(f"  tunnel attempt {i + 1}/{attempts} failed: {type(e).__name__}: {e}")
            await asyncio.sleep(delay)
    raise RuntimeError(f"could not establish RSD: {last}")


async def amfi_action(rsd, action: int) -> dict:
    """Send one amfi action over the shim service, skipping the checkin."""
    conn = await rsd.start_lockdown_service_without_checkin(SHIM)
    try:
        return await asyncio.wait_for(conn.send_recv_plist({"action": action}), timeout=20)
    finally:
        await close_quietly(conn)


async def wait_usbmux(timeout: float = 240.0) -> bool:
    from pymobiledevice3.usbmux import select_device
    deadline = asyncio.get_event_loop().time() + timeout
    while asyncio.get_event_loop().time() < deadline:
        try:
            if await select_device(SERIAL) is not None:
                return True
        except Exception:
            pass
        await asyncio.sleep(3.0)
    return False


async def main() -> int:
    log("=== stage 1: enable ===")
    rsd = await open_rsd()
    try:
        status = await rsd.get_developer_mode_status()
        log(f"DeveloperModeStatus before: {status}")
        if status:
            log("already enabled - nothing to do")
            return 0
        resp = await amfi_action(rsd, ACTION_ENABLE)
        log(f"ENABLE resp: {resp!r}")
        err = resp.get("Error") if isinstance(resp, dict) else None
        if err == "Device has a passcode set":
            log("device has a passcode set - aborting (no state change)")
            return 1
        if err is not None:
            log(f"ENABLE refused: {err}")
            return 1
        if not (isinstance(resp, dict) and resp.get("success")):
            log("ENABLE not acknowledged")
            return 1
        log("ENABLE accepted - device is restarting")
    finally:
        await close_quietly(rsd)

    log("=== stage 2: waiting for usbmux reconnect ===")
    if not await wait_usbmux():
        log("device did not reappear over usbmux within 240s")
        return 1
    log("device back on usbmux; waiting for lockdownd/RSD")
    await asyncio.sleep(12.0)

    log("=== stage 2: accept post-restart prompt ===")
    rsd = await open_rsd()
    try:
        resp = await amfi_action(rsd, ACTION_ACCEPT)
        log(f"ACCEPT resp: {resp!r}")
        await asyncio.sleep(3.0)
        status = await rsd.get_developer_mode_status()
        log(f"DeveloperModeStatus after: {status}")
        return 0 if status else 2
    finally:
        await close_quietly(rsd)


if __name__ == "__main__":
    rc = asyncio.run(main())
    log(f"done rc={rc}")
    sys.exit(rc)
