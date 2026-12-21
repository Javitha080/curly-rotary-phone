"""Probe two untested doors over the RSD tunnel:

1. com.apple.mobile.lockdown.remote.trusted -- a SECOND lockdownd endpoint.
   Speak raw lockdown protocol over it: StartService for the activation-gated
   services (installation_proxy, springboardservices, house_arrest, amfi,
   webinspector, MCInstall, file_relay) and record whether ITS gate differs
   from the classic/RSD-shim gate (ServiceProhibited).

2. com.apple.PurpleReverseProxy.{Ctrl,Conn}.shim.remote -- passed full RSD
   checkin (unlike the gated set). Read any banner, then probe with minimal
   plists and record responses.

Read-only: connection opens + protocol queries only.
Evidence: lab/logs/rrp_lockdown_probe.txt
"""
from __future__ import annotations

import asyncio
import datetime as dt
import pathlib

from pymobiledevice3.remote import userspace_tunnel

SERIAL = "00008101-001A20C201FA001E"
LOG = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\rrp_lockdown_probe.txt")
lines: list[str] = []

GATED = [
    "com.apple.mobile.installation_proxy",
    "com.apple.springboardservices",
    "com.apple.mobile.house_arrest",
    "com.apple.amfi.lockdown",
    "com.apple.webinspector",
    "com.apple.mobile.MCInstall",
    "com.apple.mobile.file_relay",
    "com.apple.mobile.backup2",
    "com.apple.misagent",
]


def log(s: str) -> None:
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8")


async def recv_plist(conn, timeout: float = 4.0):
    return await asyncio.wait_for(conn.recv_plist(), timeout=timeout)


async def probe_remote_lockdown(rsd) -> None:
    name = "com.apple.mobile.lockdown.remote.trusted"
    log(f"--- {name} ---")
    try:
        conn = await rsd.start_lockdown_service(name)
    except Exception as e:
        log(f"  start FAILED: {type(e).__name__}: {e}")
        return
    try:
        # banner / hello?
        try:
            b = await recv_plist(conn, 3.0)
            log(f"  unsolicited: {b!r}")
        except Exception:
            log("  no unsolicited banner")
        # QueryType: is this a full lockdownd protocol endpoint?
        for req in (
            {"Request": "QueryType", "Label": "probe"},
            {"Request": "GetValue", "Label": "probe", "Key": "DeviceClass"},
            {"Request": "StartService", "Label": "probe",
             "Service": "com.apple.mobile.installation_proxy"},
        ):
            try:
                await asyncio.wait_for(conn.send_plist(req), timeout=5)
                resp = await recv_plist(conn, 6.0)
                arg = req.get("Service") or req.get("Key") or ""
                log(f"  {req['Request']}({arg}) -> {resp!r}")
            except Exception as e:
                log(f"  {req['Request']} FAILED: {type(e).__name__}: {e}")
                break
    finally:
        try:
            await conn.close()
        except Exception:
            pass


async def probe_gated_set(rsd) -> None:
    """StartService each gated service through the remote-trust lockdown endpoint."""
    name = "com.apple.mobile.lockdown.remote.trusted"
    log(f"--- StartService sweep via {name} ---")
    try:
        conn = await rsd.start_lockdown_service(name)
    except Exception as e:
        log(f"  start FAILED: {type(e).__name__}: {e}")
        return
    try:
        try:
            q = await recv_plist(conn, 3.0)
            log(f"  banner: {q!r}")
        except Exception:
            pass
        for svc in GATED:
            try:
                await asyncio.wait_for(
                    conn.send_plist({"Request": "StartService", "Label": "probe", "Service": svc}),
                    timeout=5)
                resp = await recv_plist(conn, 6.0)
                log(f"  {svc} -> {resp!r}")
            except Exception as e:
                log(f"  {svc} FAILED: {type(e).__name__}: {e}")
                # connection may be dead after an error; reopen
                try:
                    await conn.close()
                except Exception:
                    pass
                try:
                    conn = await rsd.start_lockdown_service(name)
                except Exception as e2:
                    log(f"  reopen FAILED: {e2}")
                    return
    finally:
        try:
            await conn.close()
        except Exception:
            pass


async def probe_rrp(rsd) -> None:
    for name in ("com.apple.PurpleReverseProxy.Ctrl.shim.remote",
                 "com.apple.PurpleReverseProxy.Conn.shim.remote"):
        log(f"--- {name} ---")
        try:
            conn = await rsd.start_lockdown_service(name)
        except Exception as e:
            log(f"  start FAILED: {type(e).__name__}: {e}")
            continue
        try:
            try:
                b = await recv_plist(conn, 3.0)
                log(f"  banner: {b!r}")
            except Exception:
                log("  no banner")
            probes = [
                {},
                {"Request": "QueryType"},
                {"Command": "Status"},
                {"Request": "Status"},
                {"cmd": "status"},
            ]
            for p in probes:
                try:
                    await asyncio.wait_for(conn.send_plist(p), timeout=4)
                    resp = await recv_plist(conn, 4.0)
                    log(f"  send {p!r} -> {resp!r}")
                except Exception as e:
                    log(f"  send {p!r} -> {type(e).__name__}: {e}")
                    break
        finally:
            try:
                await conn.close()
            except Exception:
                pass


async def main() -> int:
    log(f"probe {dt.datetime.now().isoformat(timespec='seconds')}")
    rsd = await userspace_tunnel.establish_userspace_rsd(serial=SERIAL)
    try:
        await probe_rrp(rsd)
        await probe_remote_lockdown(rsd)
        await probe_gated_set(rsd)
    finally:
        try:
            await rsd.close()
        except Exception:
            pass
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
