"""Minimal DHCP server for captive-portal Mode A (spec gap-fill).

Mode A makes this host the AP, the DNS server *and* the DHCP server.  The spec
requires DHCP option 114 (RFC 8910, captive-portal API URL) but lists no DHCP
component, so this is it: a single-threaded responder that answers DISCOVER
with OFFER and REQUEST with ACK, hands out leases on the hosted subnet and
carries option 114 so iOS learns the portal URL from layer 2 alone.

Only what a captive-portal test needs — no renewal/rebind dance, no NAK
storms.  Bind UDP :67 (requires admin).

    python lab/tools/portal/dhcp_server.py --our-ip 192.168.137.1 \\
        --subnet 192.168.137.0/24
"""
from __future__ import annotations

import argparse
import ipaddress
import pathlib
import socket
import struct
import sys
import threading

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import _common as C  # noqa: E402

MAGIC = b"\x63\x82\x53\x63"
DISCOVER, OFFER, REQUEST, ACK = 1, 2, 3, 5
OPT_MSGTYPE, OPT_SERVERID, OPT_LEASE, OPT_MASK, OPT_ROUTER, OPT_DNS, OPT_CAPTIVE, OPT_END = (
    53, 54, 51, 1, 3, 6, 114, 255,
)


def opt(code: int, value: bytes) -> bytes:
    return bytes([code, len(value)]) + value


def parse_options(data: bytes) -> dict[int, bytes]:
    opts: dict[int, bytes] = {}
    i = 0
    while i < len(data):
        code = data[i]
        if code == OPT_END:
            break
        if code == 0:  # pad
            i += 1
            continue
        if i + 1 >= len(data):
            break
        length = data[i + 1]
        opts[code] = data[i + 2 : i + 2 + length]
        i += 2 + length
    return opts


def build_reply(
    req: bytes,
    msgtype: int,
    yiaddr: str,
    server_ip: str,
    mask: str,
    router: str,
    dns: str,
    lease: int,
    captive_url: str,
) -> bytes:
    # reuse the client's header but fill our fields
    op, htype, hlen, hops = req[0], req[1], req[2], req[3]
    xid = req[4:8]
    secs, flags = req[8:10], req[10:12]
    giaddr = req[24:28]
    chaddr = req[28:44]
    head = bytes([op, htype, hlen, hops])
    head += xid + secs + flags
    head += b"\x00" * 4                 # ciaddr
    head += socket.inet_aton(yiaddr)    # yiaddr
    head += socket.inet_aton(server_ip) # siaddr
    head += giaddr
    head += chaddr
    head += b"\x00" * 64                # sname
    head += b"\x00" * 128               # file
    head += MAGIC
    body = b""
    body += opt(OPT_MSGTYPE, bytes([msgtype]))
    body += opt(OPT_SERVERID, socket.inet_aton(server_ip))
    body += opt(OPT_LEASE, struct.pack("!I", lease))
    body += opt(OPT_MASK, socket.inet_aton(mask))
    body += opt(OPT_ROUTER, socket.inet_aton(router))
    body += opt(OPT_DNS, socket.inet_aton(dns))
    body += opt(OPT_CAPTIVE, captive_url.encode("utf-8"))
    body += bytes([OPT_END])
    return head + body


class DhcpServer:
    def __init__(
        self,
        our_ip: str,
        subnet: str,
        captive_url: str,
        lease: int = 600,
        dns: str | None = None,
    ):
        net = ipaddress.ip_network(subnet, strict=False)
        self.our_ip = our_ip
        self.net = net
        self.mask = str(net.netmask)
        self.router = our_ip
        self.dns = dns or our_ip
        self.captive_url = captive_url
        self.lease = lease
        hosts = [str(h) for h in net.hosts()]
        # skip the server itself; pool = the rest
        self.pool = [h for h in hosts if h != our_ip]
        self.leases: dict[str, str] = {}   # mac -> ip
        self._stop = threading.Event()
        self.sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        self.sock.bind(("", 67))
        self.sock.settimeout(1.0)

    def _alloc(self, mac: str) -> str:
        if mac in self.leases:
            return self.leases[mac]
        used = set(self.leases.values())
        for ip in self.pool:
            if ip not in used:
                self.leases[mac] = ip
                return ip
        # pool exhausted: recycle the first lease
        ip = self.pool[0]
        self.leases[mac] = ip
        return ip

    def serve_forever(self) -> None:
        print(f"[*] DHCP on :67  subnet={self.net}  our={self.our_ip}  "
              f"captive={self.captive_url}")
        while not self._stop.is_set():
            try:
                data, addr = self.sock.recvfrom(4096)
            except socket.timeout:
                continue
            except OSError:
                break
            if len(data) < 240 or data[236:240] != MAGIC:
                continue
            try:
                hlen = data[2]
                mac = ":".join(f"{b:02x}" for b in data[28:28 + hlen])
                opts = parse_options(data[240:])
                # a zero-length option-53 would make [0] raise: guard it, and
                # wrap the dispatch so one malformed packet can never kill
                # the DHCP thread (it is a daemon — the death would be silent)
                mt = opts.get(OPT_MSGTYPE, b"\x00")
                mtype = mt[0] if mt else 0
                if mtype == DISCOVER:
                    yi = self._alloc(mac)
                    reply = build_reply(data, OFFER, yi, self.our_ip, self.mask,
                                        self.router, self.dns, self.lease, self.captive_url)
                    self._send(reply, addr, data, mac, yi, "OFFER")
                elif mtype == REQUEST:
                    yi = self._alloc(mac)
                    reply = build_reply(data, ACK, yi, self.our_ip, self.mask,
                                        self.router, self.dns, self.lease, self.captive_url)
                    self._send(reply, addr, data, mac, yi, "ACK")
            except Exception as exc:  # noqa: BLE001
                print(f"[dhcp] packet from {addr} ignored: "
                      f"{type(exc).__name__}: {exc}", flush=True)

    def _send(self, reply: bytes, addr, req: bytes, mac: str, yi: str, kind: str) -> None:
        # broadcast: the client has no address yet
        try:
            self.sock.sendto(reply, ("255.255.255.255", 68))
        except OSError:
            try:
                self.sock.sendto(reply, addr)
            except OSError:
                return
        print(f"[dhcp] {mac} {kind} -> {yi}", flush=True)

    def stop(self) -> None:
        self._stop.set()
        try:
            self.sock.close()
        except OSError:
            pass


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="Captive-portal DHCP server (Mode A)")
    ap.add_argument("--our-ip", required=True, help="AP/gateway IP on the hosted subnet")
    ap.add_argument("--subnet", default="192.168.137.0/24")
    ap.add_argument("--dns", default=None, help="DNS handed out (default: our-ip)")
    ap.add_argument("--lease", type=int, default=600)
    ap.add_argument("--opt114-url", default=None,
                    help="DHCP option 114 captive-portal URL "
                         "(default: http://<our-ip>/portal per spec)")
    args = ap.parse_args()

    url = args.opt114_url or f"http://{args.our_ip}/portal"
    srv = DhcpServer(args.our_ip, args.subnet, url, args.lease, args.dns)
    try:
        srv.serve_forever()
    except KeyboardInterrupt:
        print("\n[*] stopped")
    finally:
        srv.stop()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
