"""Probe mDNSResponder for DNSSEC/NSEC handling pre-activation (read-only).

Sends mDNS queries with the EDNS0 DO bit and the unicast-response (QU) bit,
parses every section of the replies, and prints record types and rdata.

usage: py mdns_nsec_probe.py <device-ip> [name ...]
"""
import random
import socket
import struct
import sys

TYPES = {1: "A", 2: "NS", 5: "CNAME", 12: "PTR", 16: "TXT", 28: "AAAA",
         33: "SRV", 41: "OPT", 43: "DS", 46: "RRSIG", 47: "NSEC",
         48: "DNSKEY", 50: "NSEC3", 51: "NSEC3PARAM", 255: "ANY"}


def enc_name(name):
    out = b""
    for label in name.rstrip(".").split("."):
        out += bytes([len(label)]) + label.encode()
    return out + b"\x00"


def build_query(name, qtype):
    tid = random.randint(0, 0xFFFF)
    header = struct.pack(">HHHHHH", tid, 0, 1, 0, 0, 1)
    question = enc_name(name) + struct.pack(">HH", qtype, 0x8001)  # QU set
    # EDNS0 OPT: root name, type 41, class 4096 (payload), ttl DO bit, rdlen 0
    opt = b"\x00" + struct.pack(">HHIH", 41, 4096, 0x00008000, 0)
    return tid, header + question + opt


def read_name(data, off):
    labels = []
    while True:
        if off >= len(data):
            return None, off
        length = data[off]
        if length == 0:
            return ".".join(labels), off + 1
        if length & 0xC0 == 0xC0:
            if off + 1 >= len(data):
                return None, off + 1
            ptr = ((length & 0x3F) << 8) | data[off + 1]
            name, _ = read_name(data, ptr)
            labels.append(name or "")
            return ".".join(labels), off + 2
        if off + 1 + length > len(data):
            return None, len(data)
        labels.append(data[off + 1:off + 1 + length].decode("ascii", "replace"))
        off += 1 + length


def parse(data):
    tid, flags, qd, an, ns, ar = struct.unpack(">HHHHHH", data[:12])
    off = 12
    out = [f"id={tid:#06x} flags={flags:#06x} qd={qd} an={an} ns={ns} ar={ar} len={len(data)}"]
    for _ in range(qd):
        name, off = read_name(data, off)
        if off + 4 > len(data):
            return out + ["truncated question"]
        qtype, qclass = struct.unpack(">HH", data[off:off + 4])
        off += 4
        out.append(f"  Q {name} type={TYPES.get(qtype, qtype)} class={qclass:#06x}")
    for section, count in (("AN", an), ("NS", ns), ("AR", ar)):
        for _ in range(count):
            name, off = read_name(data, off)
            if off + 10 > len(data):
                return out + [f"truncated {section}"]
            rtype, rclass, ttl, rdlen = struct.unpack(">HHIH", data[off:off + 10])
            off += 10
            rdata = data[off:off + rdlen]
            off += rdlen
            extra = ""
            if rtype in (47, 46, 50) and rdata:
                extra = " rdata=" + rdata[:48].hex()
            out.append(f"  {section} {name} type={TYPES.get(rtype, rtype)} ttl={ttl} rdlen={rdlen}{extra}")
    return out


def main():
    ip = sys.argv[1]
    names = sys.argv[2:] or [f"nonexistent-{random.randrange(1 << 24):06x}.local"]
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    sock.bind(("", 0))
    sock.settimeout(3.0)
    for name in names:
        for qtype in (255, 1):
            tid, pkt = build_query(name, qtype)
            sock.sendto(pkt, (ip, 5353))
            print(f"== query {name} type={TYPES.get(qtype, qtype)} tid={tid:#06x}")
            got = False
            while True:
                try:
                    resp, addr = sock.recvfrom(9000)
                except socket.timeout:
                    break
                if len(resp) < 12 or struct.unpack(">H", resp[:2])[0] != tid:
                    continue
                got = True
                print(f"  from {addr[0]}:{addr[1]}")
                for line in parse(resp):
                    print("   ", line)
            if not got:
                print("   no response")
    sock.close()


if __name__ == "__main__":
    main()
