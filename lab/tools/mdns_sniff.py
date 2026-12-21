"""Passive mDNS sniffer: join 224.0.0.251:5353 and log queries/responses.

usage: py mdns_sniff.py [seconds] [iface-ip]
"""
import socket
import struct
import sys
import time

TYPES = {1: "A", 2: "NS", 5: "CNAME", 12: "PTR", 16: "TXT", 28: "AAAA",
         33: "SRV", 41: "OPT", 43: "DS", 46: "RRSIG", 47: "NSEC",
         48: "DNSKEY", 50: "NSEC3", 255: "ANY"}


def read_name(data, off, depth=0):
    labels = []
    if depth > 8:
        return None, off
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
            name, _ = read_name(data, ptr, depth + 1)
            labels.append(name or "")
            return ".".join(labels), off + 2
        if off + 1 + length > len(data):
            return None, len(data)
        labels.append(data[off + 1:off + 1 + length].decode("ascii", "replace"))
        off += 1 + length


def parse(data):
    if len(data) < 12:
        return None
    tid, flags, qd, an, ns, ar = struct.unpack(">HHHHHH", data[:12])
    off = 12
    qs = []
    for _ in range(qd):
        name, off = read_name(data, off)
        if name is None or off + 4 > len(data):
            return None
        qtype, qclass = struct.unpack(">HH", data[off:off + 4])
        off += 4
        qs.append((name, qtype, qclass))
    rrs = []
    for section, count in (("AN", an), ("NS", ns), ("AR", ar)):
        for _ in range(count):
            name, off = read_name(data, off)
            if name is None or off + 10 > len(data):
                return (tid, flags, qs, rrs)
            rtype, rclass, ttl, rdlen = struct.unpack(">HHIH", data[off:off + 10])
            off += 10 + rdlen
            rrs.append((section, name, rtype, rclass, ttl, rdlen))
    return (tid, flags, qs, rrs)


def main():
    secs = float(sys.argv[1]) if len(sys.argv) > 1 else 60.0
    iface_ip = sys.argv[2] if len(sys.argv) > 2 else "0.0.0.0"
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    sock.bind(("", 5353))
    mreq = socket.inet_aton("224.0.0.251") + socket.inet_aton(iface_ip)
    sock.setsockopt(socket.IPPROTO_IP, socket.IP_ADD_MEMBERSHIP, mreq)
    sock.settimeout(1.0)
    start = time.time()
    count = 0
    while time.time() - start < secs:
        try:
            data, addr = sock.recvfrom(9000)
        except socket.timeout:
            continue
        parsed = parse(data)
        if not parsed:
            continue
        tid, flags, qs, rrs = parsed
        qr = "QR" if flags & 0x8000 else "Q "
        qstr = " ".join(f"{n} {TYPES.get(t, t)}" for n, t, c in qs)
        rstr = " ".join(f"{sec}:{TYPES.get(t, t)}:{n}" for sec, n, t, c, ttl, rd in rrs[:6])
        print(f"{time.strftime('%H:%M:%S')} {addr[0]}:{addr[1]} {qr} id={tid:#06x} "
              f"qd={len(qs)} an={sum(1 for r in rrs if r[0] == 'AN')} "
              f"Q[{qstr}] R[{rstr}] len={len(data)}", flush=True)
        count += 1
    print(f"# done, {count} packets", flush=True)


if __name__ == "__main__":
    main()
