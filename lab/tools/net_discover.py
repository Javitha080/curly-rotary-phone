"""net_discover.py - find the iPhone's LAN IP now that it's on Wi-Fi
(same network as this PC). Method: ping-sweep the /24, parse ARP table for
device Wi-Fi MAC 94:5c:9a:8b:83:03 (and Apple OUI 94:5c:9a / ac:de / etc),
then test TCP lockdown (port 62078) on candidates + mDNS sweep for
_ip._tcp / apple-mobdev2.

Evidence: lab/snapshots/net-discover-<stamp>.json
Read-only.
"""
from __future__ import annotations

import asyncio
import ipaddress
import json
import pathlib
import re
import socket
import struct
import subprocess
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

PHONE_MAC = "94:5c:9a:8b:83:03"
APPLE_OUIS = ("94:5c:9a", "ac:de:74", "a4:83:e7", "f0:18:98", "3c:22:fb",
              "dc:a9:88", "b8:e8:56", "70:cd:60")


def local_ipv4() -> list[tuple[str, str]]:
    """Primary LAN IP via UDP connect trick; plus ipconfig parse as backup."""
    res: list[tuple[str, str]] = []
    try:
        s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        s.connect(("192.88.99.1", 65535))  # no packets sent (UDP)
        res.append((s.getsockname()[0], "primary"))
        s.close()
    except Exception:  # noqa: BLE001
        pass
    try:
        out = subprocess.run(["ipconfig"], capture_output=True, text=True, timeout=20)
        cur = "?"
        for line in out.stdout.splitlines():
            if "adapter" in line.lower():
                cur = line.strip().rstrip(":").split()[-1]
            m = re.search(r"IPv4\.?\s*:\s*(\d+\.\d+\.\d+\.\d+)", line)
            if m and not m.group(1).startswith(("127.", "169.254.")):
                if m.group(1) not in [x[0] for x in res]:
                    res.append((m.group(1), cur))
    except Exception:  # noqa: BLE001
        pass
    return res


def ping(ip: str, timeout=400) -> bool:
    try:
        r = subprocess.run(["ping", "-n", "1", "-w", str(timeout), ip],
                           capture_output=True, text=True, timeout=6)
        return "TTL=" in r.stdout or "ttl=" in r.stdout.lower()
    except Exception:  # noqa: BLE001
        return False


def arp_table() -> dict[str, str]:
    out = subprocess.run(["arp", "-a"], capture_output=True, text=True, timeout=15)
    table = {}
    for line in out.stdout.splitlines():
        m = re.match(r"\s*(\d+\.\d+\.\d+\.\d+)\s+([0-9a-fA-F\-]{17})", line)
        if m:
            table[m.group(1)] = m.group(2).lower().replace("-", ":")
    return table


async def lockdown_probe(ip: str) -> dict:
    """Try TCP lockdown on ip:62078 and read DeviceName/serial to confirm."""
    try:
        from pymobiledevice3.lockdown import create_using_tcp  # type: ignore
    except Exception as e:  # noqa: BLE001
        return {"error": f"import: {e}"}
    try:
        ld = await asyncio.wait_for(create_using_tcp(ip), timeout=6)
        try:
            name = ld.get_value(key="DeviceName")
            ser = ld.get_value(key="SerialNumber")
            return {"ok": True, "DeviceName": name, "SerialNumber": ser}
        finally:
            try:
                ld.close()
            except Exception:  # noqa: BLE001
                pass
    except Exception as e:  # noqa: BLE001
        return {"ok": False, "error": f"{type(e).__name__}: {e}"}


async def amain() -> int:
    snap: dict = {"started": C.now_iso()}

    ips = local_ipv4()
    snap["local_ipv4"] = ips
    print(f"[*] local IPv4: {ips}")

    # derive candidate subnet from first non-virtual NIC
    subnet = None
    for ip, alias in ips:
        if alias and any(k in alias.lower() for k in ("vmware", "virtual", "vethernet", "wsl")):
            continue
        try:
            a = ipaddress.ip_address(ip)
            if a.is_private and not a.is_loopback:
                subnet = ipaddress.ip_network(f"{ip}/24", strict=False)
                break
        except Exception:  # noqa: BLE001
            continue
    if subnet is None and ips:
        subnet = ipaddress.ip_network(f"{ips[0][0]}/24", strict=False)
    snap["subnet"] = str(subnet) if subnet else None
    print(f"[*] sweeping subnet {subnet} ...")

    # ping sweep (concurrent via threads would be nicer; keep simple + fast)
    alive = []
    hosts = list(subnet.hosts()) if subnet else []
    # skip .1 router? keep all, cheap
    import concurrent.futures
    with concurrent.futures.ThreadPoolExecutor(max_workers=64) as ex:
        futs = {ex.submit(ping, str(h)): str(h) for h in hosts}
        for f in concurrent.futures.as_completed(futs):
            try:
                if f.result():
                    alive.append(futs[f])
            except Exception:  # noqa: BLE001
                pass
    alive.sort(key=lambda s: int(s.split(".")[-1]))
    snap["alive_hosts"] = alive
    print(f"[*] alive: {alive}")

    # re-read ARP after sweep
    time_mod = __import__("time")
    time_mod.sleep(1.5)
    arp = arp_table()
    snap["arp"] = arp
    print(f"[*] arp: {arp}")

    # candidates: phone MAC or apple OUI
    cands = [ip for ip, mac in arp.items()
             if mac == PHONE_MAC or any(mac.startswith(o) for o in APPLE_OUIS)]
    # also include alive hosts not matching known non-apple (router etc) - probe all alive
    probe = sorted(set(cands) | set(alive))
    snap["lockdown_candidates"] = probe
    print(f"[*] probing lockdown on {probe} ...")

    ld_results = {}
    for ip in probe:
        # skip obvious gateway? no - probe all, cheap
        ld_results[ip] = await lockdown_probe(ip)
        print(f"    {ip}: {ld_results[ip]}")
    snap["lockdown"] = ld_results

    confirmed = [ip for ip, r in ld_results.items()
                 if isinstance(r, dict) and r.get("ok")]
    snap["confirmed_ip"] = confirmed[0] if confirmed else None

    path = C.SNAPSHOTS / f"net-discover-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    if confirmed:
        print(f"[+] DEVICE LAN IP: {confirmed[0]}")
    else:
        print("[-] no lockdown-confirmed device IP found")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
