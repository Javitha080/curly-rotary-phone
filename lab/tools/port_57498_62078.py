"""Probe TCP 57498 and 62078 on the phone.

62078 = classic lockdownd over network (iphone-sync): speak raw lockdown plist
  -> QueryType, GetValue, then StartService for GATED services (install gate
     differential vs USB lockdown).
57498 = unknown: banner + raw bplist + len-prefixed bplist (same matrix as 49152).

Evidence: lab/logs/port_57498_62078.txt
"""
from __future__ import annotations

import datetime as dt
import pathlib
import plistlib
import socket
import struct

HOST = "192.168.8.102"
LOG = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\port_57498_62078.txt")
lines: list[str] = []


def log(s: str = "") -> None:
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8", errors="replace")


def show(tag: str, data: bytes | None) -> None:
    if data is None:
        log(f"    {tag}: <no data/closed>")
        return
    text = data[:500]
    if text and all(32 <= c < 127 or c in (9, 10, 13) for c in text[:64]):
        log(f"    {tag}: {len(data)} B text={text[:400]!r}")
    else:
        log(f"    {tag}: {len(data)} B hex={text[:240].hex()}")


def recv_all(s: socket.socket, timeout: float = 4.0) -> bytes:
    s.settimeout(timeout)
    chunks: list[bytes] = []
    try:
        while True:
            b = s.recv(4096)
            if not b:
                break
            chunks.append(b)
            if len(b) < 4096:
                s.settimeout(1.0)
    except socket.timeout:
        pass
    return b"".join(chunks)


def probe_57498() -> None:
    log("-- 57498 banner --")
    try:
        s = socket.create_connection((HOST, 57498), timeout=5)
        show("banner", recv_all(s, 3.0))
        bp = plistlib.dumps({}, fmt=plistlib.FMT_BINARY)
        s.sendall(bp)
        show("raw-bplist reply", recv_all(s, 3.0))
        s.close()
    except Exception as e:
        log(f"    {type(e).__name__}: {e}")
    log("-- 57498 len-prefix bplist --")
    try:
        s = socket.create_connection((HOST, 57498), timeout=5)
        bp = plistlib.dumps({"Request": "QueryType"}, fmt=plistlib.FMT_BINARY)
        s.sendall(struct.pack(">I", len(bp)) + bp)
        show("reply", recv_all(s, 3.0))
        s.close()
    except Exception as e:
        log(f"    {type(e).__name__}: {e}")


def ld_session(port: int, req: dict) -> dict | None:
    """One-shot lockdown request/response over a fresh TCP connection."""
    s = socket.create_connection((HOST, port), timeout=6)
    try:
        s.sendall(plistlib.dumps(req, fmt=plistlib.FMT_BINARY))
        data = recv_all(s, 5.0)
        if not data:
            return None
        return plistlib.loads(data)
    finally:
        s.close()


def probe_62078() -> None:
    log("-- 62078 QueryType --")
    try:
        r = ld_session(62078, {"Request": "QueryType", "Label": "probe"})
        log(f"    -> {r!r}")
    except Exception as e:
        log(f"    {type(e).__name__}: {e}")
        return
    log("-- 62078 GetValue(DeviceClass) --")
    try:
        r = ld_session(62078, {"Request": "GetValue", "Key": "DeviceClass", "Label": "probe"})
        log(f"    -> {r!r}")
    except Exception as e:
        log(f"    {type(e).__name__}: {e}")
    # same connection may be needed for session; try StartService in ONE session
    # with a handshake-free attempt (no ValidatePair, no pair record needed for reads)
    for svc in (
        "com.apple.mobile.installation_proxy",
        "com.apple.springboardservices",
        "com.apple.amfi.lockdown",
        "com.apple.mobileactivationd",
        "com.apple.afc",
    ):
        log(f"-- 62078 StartService {svc} (fresh conn, no session) --")
        try:
            r = ld_session(62078, {"Request": "StartService", "Service": svc, "Label": "probe"})
            log(f"    -> {r!r}")
        except Exception as e:
            log(f"    {type(e).__name__}: {e}")


def main() -> int:
    log(f"probe {dt.datetime.now().isoformat(timespec='seconds')} -> {HOST}")
    probe_57498()
    probe_62078()
    log("done")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
