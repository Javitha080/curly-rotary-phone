"""Passive DNS-SD discovery: list every service the phone (and LAN) advertises,
so we can identify the listener on TCP 49152.

Sends a generic PTR query (_services._dns-sd._udp.local) + a few common
service-type queries to 224.0.0.251:5353, parses all answers.

Host-side only. Evidence: lab/logs/mdns_discover.txt
"""
from __future__ import annotations

import datetime as dt
import pathlib
import socket
import struct
import time

OUT = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\mdns_discover.txt")
PHONE_IP = "192.168.8.102"
MCAST = "224.0.0.251"
PORT = 5353

lines: list[str] = []


def log(s: str) -> None:
    print(s)
    lines.append(s)


def encode_name(name: str) -> bytes:
    out = b""
    for label in name.rstrip(".").split("."):
        b = label.encode()
        out += bytes([len(b)]) + b
    return out + b"\x00"


def decode_name(data: bytes, off: int) -> tuple[str, int]:
    labels = []
    jumped = False
    start = off
    while True:
        if off >= len(data):
            return ".".join(labels), off
        l = data[off]
        if l == 0:
            off += 1
            break
        if l & 0xC0 == 0xC0:
            ptr = struct.unpack_from(">H", data, off)[0] & 0x3FFF
            if not jumped:
                start = off + 2
                jumped = True
            off = ptr
            continue
        off += 1
        labels.append(data[off:off + l].decode("utf-8", "replace"))
        off += l
    return ".".join(labels), (start if jumped else off)


def query(qtype: int, qname: str, tid: int = 0x7700) -> bytes:
    # flags=0 (standard query), 1 question
    hdr = struct.pack(">HHHHHH", tid, 0x0000, 1, 0, 0, 0)
    q = encode_name(qname) + struct.pack(">HH", qtype, 1)  # IN
    return hdr + q


def parse(data: bytes) -> list[str]:
    out = []
    if len(data) < 12:
        return out
    tid, flags, qd, an, ns, ar = struct.unpack_from(">HHHHHH", data, 0)
    off = 12
    for _ in range(qd):
        _, off = decode_name(data, off)
        off += 4
    for section, cnt in (("AN", an), ("NS", ns), ("AR", ar)):
        for _ in range(cnt):
            name, off = decode_name(data, off)
            if off + 10 > len(data):
                break
            rtype, rclass, ttl, rdlen = struct.unpack_from(">HHIH", data, off)
            off += 10
            rdata = data[off:off + rdlen]
            off += rdlen
            if rtype == 12:  # PTR
                target, _ = decode_name(data, off - rdlen)
                out.append(f"{section} PTR {name} -> {target}")
            elif rtype == 1:  # A
                out.append(f"{section} A   {name} -> {socket.inet_ntoa(rdata)}")
            elif rtype == 16:  # TXT
                txts, p = [], 0
                while p < len(rdata):
                    n = rdata[p]
                    txts.append(rdata[p + 1:p + 1 + n].decode("utf-8", "replace"))
                    p += 1 + n
                out.append(f"{section} TXT {name} -> {txts}")
            elif rtype == 33 and len(rdata) >= 6:  # SRV
                prio, wgt, port = struct.unpack_from(">HHH", rdata, 0)
                target, _ = decode_name(rdata, 6)
                out.append(f"{section} SRV {name} -> {target}:{port} (prio {prio})")
            else:
                out.append(f"{section} TYPE{rtype} {name} rdlen={rdlen}")
    return out


def ask(qtype: int, qname: str, wait: float = 2.0) -> list[str]:
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    try:
        sock.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_TTL, 1)
        sock.settimeout(wait)
        sock.bind(("", 0))
        sock.sendto(query(qtype, qname), (MCAST, PORT))
        seen: list[str] = []
        deadline = time.time() + wait
        while time.time() < deadline:
            try:
                data, addr = sock.recvfrom(4096)
            except socket.timeout:
                break
            if addr[0] == socket.gethostbyname(socket.gethostname()):
                continue
            for line in parse(data):
                entry = f"[{addr[0]}] {line}"
                if entry not in seen:
                    seen.append(entry)
        return seen
    finally:
        sock.close()


def main() -> int:
    log(f"mDNS discovery {dt.datetime.now().isoformat(timespec='seconds')}")
    log(f"phone = {PHONE_IP}")
    queries = [
        (12, "_services._dns-sd._udp.local"),
        (12, "_remotepairing._tcp.local"),
        (12, "_com.apple.mobile.lockdown._tcp.local"),
        (12, "_apple-mobdev2._tcp.local"),
        (12, "_rfb._tcp.local"),
        (12, "_companion-link._tcp.local"),
        (12, "_rapport._tcp.local"),
        (12, "_healthkit._tcp.local"),
        (12, "_apple-recovery._tcp.local"),
        (12, "_mediaremote._tcp.local"),
        (12, "_airplay._tcp.local"),
        (12, "_com.apple.sharing._tcp.local"),
    ]
    for qt, qn in queries:
        res = ask(qt, qn)
        log(f"-- query {qn} -> {len(res)} answers")
        for r in res[:30]:
            log(f"   {r}")
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
