"""Phase 4 — actually CONNECT to every UsesRemoteXPC RSD service.

The earlier sweep only *created* RemoteXPCConnection objects (start_service returns
unconnected), so XPC reachability at Hello was never measured. Here we run the real
RemoteXPC handshake (connect -> HTTP/2-style handshake) per service, then send one
benign probe request to services that connect.

Read-only: connect + one MessageType probe per service.
Evidence: lab/logs/rsd_xpc_sweep.txt
"""
from __future__ import annotations

import asyncio
import datetime as dt
import pathlib

from pymobiledevice3.remote import userspace_tunnel

SERIAL = "00008101-001A20C201FA001E"
LOG = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\rsd_xpc_sweep.txt")
lines: list[str] = []

# high-value services: send one probe request after a successful handshake
PROBE = {
    "installcoordination",
    "storage_mounter",
    "logTransfer",
    "cryptexd",
    "timed",
    "sysdiagnose",
    "fetchSymbols",
    "modelmanager",
    "corecaptured",
}


def log(s: str) -> None:
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8")


def fmt(obj) -> str:
    if isinstance(obj, dict):
        return repr({k: obj[k] for k in list(obj)[:8]})[:400]
    return repr(obj)[:400]


async def close_conn(conn) -> None:
    try:
        r = conn.close()
        if asyncio.iscoroutine(r):
            await r
    except Exception:
        pass


async def main() -> int:
    log(f"RSD RemoteXPC connectivity sweep {dt.datetime.now().isoformat(timespec='seconds')}")
    rsd = await userspace_tunnel.establish_userspace_rsd(serial=SERIAL)
    try:
        pi = getattr(rsd, "peer_info", None) or {}
        services = pi.get("Services") or {}
        xpc: list[str] = []
        for name in sorted(services):
            entry = services.get(name) or {}
            props = entry.get("Properties", entry) if isinstance(entry, dict) else {}
            if props.get("UsesRemoteXPC"):
                xpc.append(name)
        log(f"UsesRemoteXPC services: {len(xpc)}")

        connected: list[str] = []
        for name in xpc:
            try:
                conn = await rsd.start_service(name)
                # start_service may return ServiceConnection for non-XPC names; guard
                if not hasattr(conn, "connect"):
                    log(f"  NOCONNECT-METHOD  {name}  ({type(conn).__name__})")
                    continue
                await asyncio.wait_for(conn.connect(), timeout=10)
            except Exception as e:
                log(f"  FAIL  {name}  {type(e).__name__}: {str(e)[:160]}")
                continue
            connected.append(name)
            log(f"  CONNECTED  {name}")
            # benign probe for high-value services
            if any(k.lower() in name.lower() for k in PROBE):
                try:
                    resp = await asyncio.wait_for(
                        conn.send_receive_request({"MessageType": "__probe__"}),
                        timeout=8,
                    )
                    log(f"    probe response: {fmt(resp)}")
                except Exception as e:
                    log(f"    probe: {type(e).__name__}: {str(e)[:200]}")
            await close_conn(conn)

        log("")
        log(f"=== CONNECTED: {len(connected)} / {len(xpc)} ===")
        for n in connected:
            log(f"  {n}")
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
