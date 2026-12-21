"""mDNS watch diagnostic: bind 5353, join group, send one query, log all packets.

usage: py mdns_watch.py [seconds] [iface-ip] [qname]
"""
import socket
import struct
import sys
import time

from mdns_sniff import parse, TYPES


def enc_name(name):
    out = b""
    for label in name.rstrip(".").split("."):
        out += bytes([len(label)]) + label.encode()
    return out + b"\0"


def main():
    secs = float(sys.argv[1]) if len(sys.argv) > 1 else 15.0
    iface_ip = sys.argv[2] if len(sys.argv) > 2 else "0.0.0.0"
    qname = sys.argv[3] if len(sys.argv) > 3 else "_apple-mobdev2._tcp.local"

    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    try:
        sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
    except (AttributeError, OSError):
        pass
    sock.bind(("", 5353))
    mreq = socket.inet_aton("224.0.0.251") + socket.inet_aton(iface_ip)
    sock.setsockopt(socket.IPPROTO_IP, socket.IP_ADD_MEMBERSHIP, mreq)
    sock.settimeout(0.5)

    q = enc_name(qname) + struct.pack(">HH", 255, 1)
    pkt = struct.pack(">HHHHHH", 0, 0, 1, 0, 0, 0) + q
    sock.sendto(pkt, ("224.0.0.251", 5353))
    print(f"# sent ANY {qname} from {iface_ip}", flush=True)

    start = time.time()
    count = 0
    while time.time() - start < secs:
        try:
            data, addr = sock.recvfrom(9000)
        except socket.timeout:
            continue
        count += 1
        parsed = parse(data)
        if not parsed:
            print(f"{time.time()-start:6.1f} {addr[0]}:{addr[1]} unparsed {len(data)}B", flush=True)
            continue
        tid, flags, qs, rrs = parsed
        qr = "QR" if flags & 0x8000 else "Q "
        qstr = " ".join(f"{n} {TYPES.get(t, t)}" for n, t, c in qs)
        rstr = " ".join(f"{sec}:{TYPES.get(t, t)}:{n}" for sec, n, t, c, ttl, rd in rrs[:8])
        print(f"{time.time()-start:6.1f} {addr[0]}:{addr[1]} {qr} id={tid:#06x} qd={len(qs)} "
              f"Q[{qstr}] R[{rstr}] len={len(data)}", flush=True)
    print(f"# done, {count} packets", flush=True)


if __name__ == "__main__":
    main()
