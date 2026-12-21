"""Identify TCP 49152 on 192.168.8.102 (nmap: open, top-100 only hit).

Candidates: rapportd LAN listener (AirPlay/RemotePairing -> CVE-2026-132447 surface),
remoteXPC, lockdownd-network. Each probe uses a FRESH connection:
  1. banner only (read first)
  2. raw bplist {}          -> lockdownd-style would answer Error/Request echo
  3. 4-byte-BE-len + bplist -> remoteXPC/rapportd length-prefixed style
  4. HTTP GET /info         -> AirPlay/RTSP-ish
  5. b"AirPlay\\x00"         -> AirPlay pairing magic

Evidence: lab/logs/port49152.txt
"""
from __future__ import annotations

import datetime as dt
import pathlib
import plistlib
import socket
import struct

HOST = "192.168.8.102"
PORT = 49152
LOG = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\port49152.txt")
lines: list[str] = []


def log(s: str = "") -> None:
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8", errors="replace")


def show(tag: str, data: bytes | None) -> None:
    if data is None:
        log(f"  {tag}: <no data / closed>")
        return
    text = data[:400]
    printable = all(32 <= c < 127 or c in (9, 10, 13) for c in text[:64]) and text
    if printable:
        log(f"  {tag}: {len(data)} B text={text[:340]!r}")
    else:
        log(f"  {tag}: {len(data)} B hex={text[:200].hex()}")


def probe(name: str, payload: bytes | None, wait_first: bool) -> None:
    log(f"-- probe {name} --")
    try:
        s = socket.create_connection((HOST, PORT), timeout=5)
        s.settimeout(3.5)
        try:
            if wait_first:
                try:
                    show("banner", s.recv(2048))
                except socket.timeout:
                    log("  banner: <timeout, nothing sent>")
            if payload is not None:
                s.sendall(payload)
                try:
                    show("reply", s.recv(4096))
                except socket.timeout:
                    log("  reply: <timeout after send>")
        finally:
            s.close()
    except Exception as e:
        log(f"  {type(e).__name__}: {e}")


def main() -> int:
    log(f"port49152 probe {dt.datetime.now().isoformat(timespec='seconds')} -> {HOST}:{PORT}")
    bp = plistlib.dumps({}, fmt=plistlib.FMT_BINARY)
    probe("banner-only", None, wait_first=True)
    probe("raw-bplist", bp, wait_first=False)
    probe("len-prefix-bplist", struct.pack(">I", len(bp)) + bp, wait_first=False)
    probe("http-info", b"GET /info HTTP/1.1\r\nHost: 192.168.8.102\r\n\r\n", wait_first=False)
    probe("airplay-magic", b"AirPlay\x00", wait_first=False)
    log("done")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
