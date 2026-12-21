"""Send one mDNS query and dump every received packet with full RR rdata hex.

usage: py mdns_dump.py [qname] [qtype] [iface-ip] [seconds]
"""
import socket
import struct
import sys
import time

TYPES = {1: "A", 2: "NS", 5: "CNAME", 12: "PTR", 16: "TXT", 28: "AAAA",
         33: "SRV", 41: "OPT", 43: "DS", 46: "RRSIG", 47: "NSEC",
         48: "DNSKEY", 50: "NSEC3", 255: "ANY"}


def enc_name(name):
    out = b""
    for label in name.rstrip(".").split("."):
        out += bytes([len(label)]) + label.encode()
    return out + b"\0"


def read_name(data, off):
    labels = []
    while True:
        if off >= len(data):
            return None, off
        l = data[off]
        if l == 0:
            return ".".join(labels), off + 1
        if l & 0xC0 == 0xC0:
            if off + 1 >= len(data):
                return None, off + 1
            ptr = ((l & 0x3F) << 8) | data[off + 1]
            sub, _ = read_name(data, ptr)
            if sub:
                labels.append(sub)
            return ".".join(labels), off + 2
        if off + 1 + l > len(data):
            return None, len(data)
        labels.append(data[off + 1:off + 1 + l].decode("ascii", "replace"))
        off += 1 + l


def parse_full(data):
    if len(data) < 12:
        return None
    tid, flags, qd, an, ns, ar = struct.unpack(">HHHHHH", data[:12])
    off = 12
    out = [f"hdr id={tid:#06x} flags={flags:#06x} qd={qd} an={an} ns={ns} ar={ar} len={len(data)}"]
    for i in range(qd):
        name, off = read_name(data, off)
        if name is None or off + 4 > len(data):
            out.append("  <bad question>")
            return out
        qt, qc = struct.unpack(">HH", data[off:off + 4])
        off += 4
        out.append(f"  Q[{i}] {name} {TYPES.get(qt, qt)} class={qc:#06x}")
    for sec, count in (("AN", an), ("NS", ns), ("AR", ar)):
        for i in range(count):
            name, off = read_name(data, off)
            if name is None or off + 10 > len(data):
                out.append(f"  <bad {sec}[{i}]>")
                return out
            rt, rc, ttl, rdl = struct.unpack(">HHIH", data[off:off + 10])
            off += 10
            rd = data[off:off + rdl]
            ok = "ok" if len(rd) == rdl else "SHORT"
            note = ""
            if rt == 47 and rd:
                # NSEC: skip next-domain-name, then window blocks
                noff = 0
                while noff < len(rd) and rd[noff] != 0 and rd[noff] & 0xC0 != 0xC0:
                    noff += 1 + rd[noff]
                if noff < len(rd):
                    noff += 1 if rd[noff] != 0xC0 else 2
                win = rd[noff:noff + 2]
                blen = win[1] if len(win) > 1 else None
                avail = len(rd) - noff - 2 if len(rd) >= noff + 2 else -1
                note = f" nsec_nextname_bytes={noff} win={win.hex()} blen={blen} avail={avail}"
                if blen is not None and blen > avail:
                    note += " !!! BLEN>AVAIL"
            out.append(f"  {sec}[{i}] {name} {TYPES.get(rt, rt)} class={rc:#06x} ttl={ttl} "
                       f"rdlen={rdl} ({ok}) rdata={rd.hex()}{note}")
            off += rdl
    return out


def main():
    qname = sys.argv[1] if len(sys.argv) > 1 else "_apple-mobdev2._tcp.local"
    qtype = int(sys.argv[2], 0) if len(sys.argv) > 2 else 255
    iface_ip = sys.argv[3] if len(sys.argv) > 3 else "192.168.8.166"
    secs = float(sys.argv[4]) if len(sys.argv) > 4 else 4.0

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

    q = enc_name(qname) + struct.pack(">HH", qtype, 1)
    pkt = struct.pack(">HHHHHH", 0, 0, 1, 0, 0, 0) + q
    sock.sendto(pkt, ("224.0.0.251", 5353))
    print(f"# sent {TYPES.get(qtype, qtype)} {qname}", flush=True)

    start = time.time()
    seen = 0
    while time.time() - start < secs:
        try:
            data, addr = sock.recvfrom(9000)
        except socket.timeout:
            continue
        seen += 1
        print(f"\n--- {time.time()-start:6.2f} from {addr[0]}:{addr[1]}", flush=True)
        for line in parse_full(data) or ["<unparsed>"]:
            print(line, flush=True)
        print(f"  raw={data.hex()}", flush=True)
    print(f"\n# {seen} packets", flush=True)


if __name__ == "__main__":
    main()
