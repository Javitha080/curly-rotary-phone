"""LAN recon: ARP sweep, vendor lookup, mDNS service discovery, iOS port probe.

Answers: where is the phone, what does it advertise, and which ports are open.
Read-only. Requires Npcap for the ARP sweep (falls back to ping + ARP table).
"""
from __future__ import annotations

import argparse
import ipaddress
import json
import socket
import subprocess
import sys
import time

sys.path.insert(0, str(__import__("pathlib").Path(__file__).resolve().parent))
import _common as C  # noqa: E402

APPLE_SERVICES = [
    "_apple-mobdev2._tcp.local.",
    "_companion-link._tcp.local.",
    "_rdlink._tcp.local.",
    "_airplay._tcp.local.",
    "_raop._tcp.local.",
    "_device-info._tcp.local.",
    "_sleep-proxy._udp.local.",
]

IOS_PORTS = {
    62078: "lockdown / Wi-Fi sync",
    7000: "AirPlay",
    49152: "AirPlay (legacy)",
    5353: "mDNS",
    80: "HTTP",
    443: "HTTPS",
    8080: "HTTP alt",
}


def vendor(mac: str) -> str:
    try:
        from scapy.data import MANUFDB

        name = MANUFDB._get_manuf(mac.replace("-", ":").lower())
        if name and name.lower() not in (mac.lower(), mac.replace("-", ":").lower()):
            return name
    except Exception:
        pass
    return "unknown"


def arp_sweep(cidr: str, timeout: float) -> list[dict]:
    try:
        from scapy.all import ARP, Ether, conf, srp

        conf.verb = 0
        pkt = Ether(dst="ff:ff:ff:ff:ff:ff") / ARP(pdst=cidr)
        answered, _ = srp(pkt, timeout=timeout, retry=1, verbose=0)
        hosts = []
        for _sent, rcv in answered:
            hosts.append({"ip": rcv.psrc, "mac": rcv.hwsrc.lower(), "via": "arp"})
        return hosts
    except Exception as exc:  # noqa: BLE001
        print(f"[!] ARP sweep unavailable ({type(exc).__name__}: {exc}); using ping fallback")
        return ping_fallback(cidr, timeout)


def ping_fallback(cidr: str, timeout: float) -> list[dict]:
    net = ipaddress.ip_network(cidr, strict=False)
    hosts = []
    for ip in net.hosts():
        r = subprocess.run(
            ["ping", "-n", "1", "-w", str(int(timeout * 1000)), str(ip)],
            capture_output=True,
            text=True,
        )
        if "TTL=" in r.stdout.upper():
            hosts.append({"ip": str(ip), "mac": "", "via": "ping"})
    table = arp_table()
    for h in hosts:
        h["mac"] = table.get(h["ip"], "")
    return hosts


def arp_table() -> dict[str, str]:
    out = {}
    try:
        text = subprocess.run(["arp", "-a"], capture_output=True, text=True, timeout=10).stdout
    except Exception:
        return out
    for line in text.splitlines():
        parts = line.split()
        if len(parts) >= 2 and parts[0].count(".") == 3:
            mac = parts[1].lower().replace("-", ":")
            if len(mac.split(":")) == 6:
                out[parts[0]] = mac
    return out


def probe_ports(ip: str, timeout: float = 0.35) -> dict[int, str]:
    open_ports = {}
    for port, label in IOS_PORTS.items():
        try:
            with socket.create_connection((ip, port), timeout=timeout):
                open_ports[port] = label
        except OSError:
            pass
    return open_ports


def mdns_browse(seconds: float) -> list[dict]:
    try:
        from zeroconf import ServiceBrowser, ServiceListener, Zeroconf
    except ImportError:
        print("[!] zeroconf not installed; skipping mDNS")
        return []

    found: list[dict] = []

    class Listener(ServiceListener):
        def __init__(self, zc: "Zeroconf"):
            self.zc = zc

        def _record(self, type_, name):
            info = self.zc.get_service_info(type_, name, timeout=1500)
            if not info:
                return
            props = {}
            for k, v in (info.properties or {}).items():
                key = k.decode("utf-8", "replace") if isinstance(k, bytes) else str(k)
                if isinstance(v, bytes):
                    val = v.decode("utf-8", "replace")
                else:
                    val = "" if v is None else str(v)
                props[key] = val
            found.append(
                {
                    "service": type_,
                    "name": name,
                    "server": info.server,
                    "port": info.port,
                    "addresses": [socket.inet_ntoa(a) for a in info.addresses if len(a) == 4],
                    "properties": props,
                }
            )

        def add_service(self, zc, type_, name):
            self._record(type_, name)

        def update_service(self, zc, type_, name):
            self._record(type_, name)

        def remove_service(self, zc, type_, name):
            pass

    zc = Zeroconf()
    try:
        listener = Listener(zc)
        for svc in APPLE_SERVICES:
            ServiceBrowser(zc, svc, listener)
        time.sleep(seconds)
    finally:
        zc.close()

    dedup = {}
    for item in found:
        key = (item["service"], item["name"], tuple(item["addresses"]))
        dedup[key] = item
    return list(dedup.values())


def likely_phone(hosts, mdns, port_map, phone_hint):
    mdns_ips = {a for m in mdns for a in m["addresses"]}
    ranked = []
    for h in hosts:
        score = 0
        reasons = []
        mac = h.get("mac", "")
        if h["ip"] == phone_hint:
            score += 10
            reasons.append("hinted IP")
        if h["ip"] in mdns_ips:
            score += 6
            reasons.append("advertised via mDNS")
        if mac:
            v = vendor(mac)
            if "apple" in v.lower():
                score += 3
                reasons.append(v)
            first = int(mac.split(":")[0], 16)
            if first & 0x02:
                score += 1
                reasons.append("locally-administered MAC (private Wi-Fi)")
        open_ports = port_map.get(h["ip"], {})
        if 62078 in open_ports:
            score += 5
            reasons.append("62078 open")
        if 7000 in open_ports or 49152 in open_ports:
            score += 2
            reasons.append("AirPlay port open")
        if score:
            ranked.append({"ip": h["ip"], "mac": mac, "score": score, "reasons": reasons})
    ranked.sort(key=lambda r: r["score"], reverse=True)
    return ranked


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="LAN + mDNS recon for the iPhone lab")
    ap.add_argument("--cidr", default=None, help="subnet to sweep (default: local /24)")
    ap.add_argument("--timeout", type=float, default=1.5, help="ARP/ping timeout seconds")
    ap.add_argument("--mdns", type=float, default=5.0, help="mDNS browse seconds (0 to skip)")
    ap.add_argument("--no-ports", action="store_true", help="skip TCP port probing")
    ap.add_argument("--phone", default=None, help="expected phone IP, ranks it first")
    ap.add_argument("--json", default=None, help="output JSON path")
    args = ap.parse_args()

    C.ensure_dirs()
    cidr = args.cidr or C.default_cidr()
    started = C.now_iso()
    print(f"[*] local={C.local_ipv4()}  cidr={cidr}  at {started}")

    hosts = arp_sweep(cidr, args.timeout)
    hosts.sort(key=lambda h: ipaddress.ip_address(h["ip"]))
    print(f"[*] hosts: {len(hosts)}")
    for h in hosts:
        v = vendor(h["mac"]) if h.get("mac") else "?"
        print(f"    {h['ip']:<15} {h.get('mac') or '?':<17} {v}")

    mdns = mdns_browse(args.mdns) if args.mdns > 0 else []
    print(f"[*] mDNS records: {len(mdns)}")
    for m in mdns:
        addrs = ",".join(m["addresses"]) or "?"
        props = ", ".join(f"{k}={v}" for k, v in list(m["properties"].items())[:6])
        print(f"    {m['service']:<34} {addrs:<15} port={m['port']}")
        print(f"      name={m['name']}")
        if props:
            print(f"      txt={props}")

    port_map = {}
    if not args.no_ports:
        suspects = {h["ip"] for h in hosts}
        suspects |= {a for m in mdns for a in m["addresses"]}
        for ip in sorted(suspects):
            ports = probe_ports(ip)
            if ports:
                port_map[ip] = ports
                label = ", ".join(f"{p}({n})" for p, n in ports.items())
                print(f"[*] ports {ip}: {label}")

    ranked = likely_phone(hosts, mdns, port_map, args.phone)
    print("[*] ranked candidates:")
    for r in ranked[:5]:
        print(f"    {r['ip']:<15} score={r['score']:<3} {', '.join(r['reasons'])}")
    if not ranked:
        print("    (none — phone may be off, on another subnet, or AP-isolated)")

    result = {
        "started": started,
        "local_ip": C.local_ipv4(),
        "cidr": cidr,
        "hosts": hosts,
        "mdns": mdns,
        "ports": {ip: {str(p): n for p, n in m.items()} for ip, m in port_map.items()},
        "candidates": ranked,
    }
    out = C.SNAPSHOTS / (args.json or f"net-{C.stamp()}.json")
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(result, indent=2), encoding="utf-8")
    print(f"[*] saved {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
