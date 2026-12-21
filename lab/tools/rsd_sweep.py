"""Sweep every RSD service advertised over the userspace tunnel: attempt to START
each one (open + immediate close, no protocol traffic) and record the result.

Purpose: classic lockdown offered 11 services while Unactivated; the RSD handshake
advertises ~70. Which of those actually START is the real reachable surface at Hello.

Read-only: connection open/close only, zero messages sent.
Evidence: lab/logs/rsd_sweep.txt
"""
from __future__ import annotations

import asyncio
import datetime as dt
import pathlib

from pymobiledevice3.remote import userspace_tunnel

SERIAL = "00008101-001A20C201FA001E"
LOG = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\rsd_sweep.txt")
lines: list[str] = []


def log(s: str) -> None:
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8")


def collect_services(rsd) -> dict:
    # RemoteServiceDiscoveryService stores the handshake at .peer_info
    pi = getattr(rsd, "peer_info", None)
    if isinstance(pi, dict):
        v = pi.get("Services")
        if isinstance(v, dict) and v:
            return v
    for attr in ("services", "Services"):
        v = getattr(rsd, attr, None)
        if isinstance(v, dict) and v:
            return v
    return {}


async def try_start(rsd, name: str, props: dict) -> tuple[str, str]:
    xpc = bool(props.get("UsesRemoteXPC"))
    if xpc:
        order = ("start_service",)
    else:
        order = ("start_lockdown_service", "start_lockdown_service_without_checkin", "start_service")
    last = "no method"
    for method_name in order:
        fn = getattr(rsd, method_name, None)
        if fn is None:
            continue
        try:
            conn = await asyncio.wait_for(fn(name), timeout=8)
        except Exception as e:
            msg = f"{type(e).__name__}: {e}"
            for key in ("ServiceProhibited", "InvalidServiceError", "InvalidService",
                        "SessionFailed", "StartServiceError", "ConnectionFailed",
                        "ConnectionTerminatedError", "RSDRequiredError"):
                if key in msg:
                    idx = msg.find(key)
                    tail = msg[idx + len(key):].strip(" .:;'\"")
                    msg = key + (f" ({tail[:70]})" if tail else "")
                    break
            last = f"{method_name}: {msg}"
            continue
        # opened: close immediately
        try:
            close = getattr(conn, "close", None)
            if close is None and hasattr(conn, "__aexit__"):
                await conn.__aexit__(None, None, None)
            elif callable(close):
                r = close()
                if asyncio.iscoroutine(r):
                    await r
        except Exception:
            pass
        return "STARTED", method_name
    return "FAILED", last


async def main() -> int:
    log(f"RSD service sweep {dt.datetime.now().isoformat(timespec='seconds')}")
    rsd = await userspace_tunnel.establish_userspace_rsd(serial=SERIAL)
    try:
        services = collect_services(rsd)
        log(f"advertised services: {len(services)}")
        if not services:
            log(f"could not locate services dict; dir={[a for a in dir(rsd) if not a.startswith('_')]}")
            return 1
        started: list[str] = []
        failed: dict[str, str] = {}
        for name in sorted(services):
            entry = services[name] or {}
            props = entry.get("Properties", entry) if isinstance(entry, dict) else {}
            status, detail = await try_start(rsd, name, props or {})
            if status == "STARTED":
                started.append(name)
                log(f"  STARTED  {name}  via {detail}")
            else:
                failed[name] = detail
                log(f"  blocked  {name}  {detail}")
        log("")
        log(f"=== STARTED: {len(started)} ===")
        for n in started:
            log(f"  {n}")
        log(f"=== blocked: {len(failed)} ===")
        return 0
    finally:
        for attr in ("close", "disconnect"):
            fn = getattr(rsd, attr, None)
            if callable(fn):
                try:
                    r = fn()
                    if asyncio.iscoroutine(r):
                        await r
                except Exception:
                    pass
                break


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
