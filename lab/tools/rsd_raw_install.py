"""Raw-RSD protocol test — bypass the RSDCheckin gate (ServiceProhibited) by speaking
each gated service's own protocol directly on its raw tunnel port.

Phase 1  collect advertised services from peer_info, pick targets by substring
Phase 2  full-checkin classification refresh (pass / fail + VERBATIM error payloads)
Phase 3  per target: A) raw connect, no checkin, send real command -> recv
                     B) raw connect, checkin, capture both replies verbatim,
                        then send the real command anyway -> recv

Read-only commands only (Browse / getInterfaceOrientation / status probes).
Evidence: lab/logs/rsd_raw_install.txt
"""
from __future__ import annotations

import asyncio
import datetime as dt
import pathlib

from pymobiledevice3.remote import userspace_tunnel

SERIAL = "00008101-001A20C201FA001E"
LOG = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\rsd_raw_install.txt")
lines: list[str] = []

# substring -> (label, command plist sent as the service's first message)
TARGETS = {
    "installation_proxy": (
        "install_proxy",
        {"Command": "Browse", "ClientOptions": {"ApplicationType": "Any"}},
    ),
    "springboardservices": (
        "springboard",
        {"command": "getInterfaceOrientation"},
    ),
    "house_arrest": (
        "house_arrest",
        {"Command": "__probe__", "Identifier": "x"},
    ),
    "amfi": (
        "amfi",
        {"action": "developer-mode-status"},
    ),
    "webinspector": (
        "webinspector",
        {"Message": "__probe__"},
    ),
    "MCInstall": (
        "mcinstall",
        {"Command": "__probe__"},
    ),
}


def log(s: str) -> None:
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8")


def fmt(obj) -> str:
    if isinstance(obj, dict):
        keys = {k: obj[k] for k in list(obj)[:8]}
        return repr(keys)[:400]
    return repr(obj)[:400]


async def recv_with_timeout(conn, t: float = 10.0) -> str:
    try:
        resp = await asyncio.wait_for(conn.recv_plist(), timeout=t)
        return f"RESPONSE {fmt(resp)}"
    except asyncio.TimeoutError:
        return "TIMEOUT (no reply in 10s)"
    except Exception as e:
        return f"RECV_ERR {type(e).__name__}: {e}"


async def try_command(conn, cmd: dict) -> str:
    try:
        await asyncio.wait_for(conn.send_plist(cmd), timeout=10)
    except Exception as e:
        return f"SEND_ERR {type(e).__name__}: {e}"
    return await recv_with_timeout(conn)


async def close_conn(conn) -> None:
    try:
        r = conn.close()
        if asyncio.iscoroutine(r):
            await r
    except Exception:
        pass


async def main() -> int:
    log(f"raw-RSD install/protocol test {dt.datetime.now().isoformat(timespec='seconds')}")
    rsd = await userspace_tunnel.establish_userspace_rsd(serial=SERIAL)
    try:
        pi = getattr(rsd, "peer_info", None) or {}
        services = pi.get("Services") or {}
        log(f"advertised services: {len(services)}")

        # map targets -> actual advertised names
        picks: list[tuple[str, str, dict]] = []  # (label, full name, cmd)
        for substr, (label, cmd) in TARGETS.items():
            matches = [n for n in services if substr.lower() in n.lower()]
            if not matches:
                log(f"  MISSING  no advertised service matching {substr}")
                continue
            for n in matches:
                entry = services.get(n) or {}
                props = entry.get("Properties", entry) if isinstance(entry, dict) else {}
                xpc = bool(props.get("UsesRemoteXPC"))
                picks.append((label, n, cmd))
                log(f"  TARGET   {label}: {n}  UsesRemoteXPC={xpc}")

        # ---------- Phase 2: checkin classification with verbatim payloads ----------
        log("")
        log("=== Phase 2: full checkin on every advertised service ===")
        ok: list[str] = []
        blocked: dict[str, str] = {}
        for name in sorted(services):
            entry = services.get(name) or {}
            props = entry.get("Properties", entry) if isinstance(entry, dict) else {}
            if props.get("UsesRemoteXPC"):
                blocked[name] = "UsesRemoteXPC (skipped, not lockdown protocol)"
                continue
            try:
                conn = await rsd.start_lockdown_service_without_checkin(name)
            except Exception as e:
                blocked[name] = f"CONNECT_ERR {type(e).__name__}: {e}"
                continue
            try:
                await conn.send_plist(
                    {"Label": "pymobiledevice3", "ProtocolVersion": "2", "Request": "RSDCheckin"}
                )
                r1 = await asyncio.wait_for(conn.recv_plist(), timeout=8)
                if r1.get("Request") == "RSDCheckin":
                    r2 = await asyncio.wait_for(conn.recv_plist(), timeout=8)
                    err = r2.get("Error")
                    if err is None and r2.get("Request") == "StartService":
                        ok.append(name)
                    else:
                        blocked[name] = f"reply2={fmt(r2)}"
                else:
                    blocked[name] = f"reply1={fmt(r1)}"
            except Exception as e:
                blocked[name] = f"{type(e).__name__}: {e}"
            finally:
                await close_conn(conn)
        log(f"checkin OK: {len(ok)}   blocked: {len(blocked)}")
        for n in ok:
            log(f"  OK       {n}")
        for n, why in sorted(blocked.items()):
            log(f"  BLOCKED  {n}  {why}")

        # ---------- Phase 3: raw protocol on targets ----------
        for label, name, cmd in picks:
            log("")
            log(f"--- {label}: {name} ---")
            # A: raw, no checkin, command first
            try:
                conn = await rsd.start_lockdown_service_without_checkin(name)
            except Exception as e:
                log(f"  A connect: {type(e).__name__}: {e}")
                continue
            log(f"  A no-checkin command-first: {await try_command(conn, cmd)}")
            await close_conn(conn)

            # B: checkin (capture verbatim), then command anyway
            try:
                conn = await rsd.start_lockdown_service_without_checkin(name)
            except Exception as e:
                log(f"  B connect: {type(e).__name__}: {e}")
                continue
            try:
                await conn.send_plist(
                    {"Label": "pymobiledevice3", "ProtocolVersion": "2", "Request": "RSDCheckin"}
                )
                r1 = await asyncio.wait_for(conn.recv_plist(), timeout=8)
                log(f"  B checkin reply1: {fmt(r1)}")
                if r1.get("Request") == "RSDCheckin":
                    r2 = await asyncio.wait_for(conn.recv_plist(), timeout=8)
                    log(f"  B checkin reply2: {fmt(r2)}")
            except Exception as e:
                log(f"  B checkin: {type(e).__name__}: {e}")
            log(f"  B post-checkin command: {await try_command(conn, cmd)}")
            await close_conn(conn)

        log("")
        log("done")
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
