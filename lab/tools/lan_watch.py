"""Passive 30 s capture of the phone's LAN traffic (DNS / HTTP / mDNS)."""
from __future__ import annotations

import json
import pathlib
import sys
import time

from scapy.all import DNS, IP, TCP, UDP, Ether, Raw, sniff

PHONE = "192.168.8.102"
out = pathlib.Path("lab/logs") / f"lan-watch-{time.strftime('%Y%m%d-%H%M%S')}.jsonl"
out.parent.mkdir(parents=True, exist_ok=True)
rows = []


def handle(pkt) -> None:
    if IP not in pkt:
        return
    ip = pkt[IP]
    if ip.src != PHONE and ip.dst != PHONE:
        return
    rec = {"t": round(time.time(), 3), "src": ip.src, "dst": ip.dst}
    if UDP in pkt:
        rec["sport"], rec["dport"] = pkt[UDP].sport, pkt[UDP].dport
        if DNS in pkt and pkt[DNS].qd is not None:
            try:
                rec["dns_q"] = pkt[DNS].qd.qname.decode("latin-1")
                rec["dns_type"] = int(pkt[DNS].qd.qtype)
            except Exception:
                pass
    elif TCP in pkt:
        rec["sport"], rec["dport"] = pkt[TCP].sport, pkt[TCP].dport
        rec["flags"] = str(pkt[TCP].flags)
        if Raw in pkt:
            payload = bytes(pkt[Raw].load)
            rec["len"] = len(payload)
            if rec["dport"] == 80 or rec["sport"] == 80:
                rec["head"] = payload[:200].decode("latin-1", "replace")
    rows.append(rec)
    line = json.dumps(rec)
    with out.open("a", encoding="utf-8") as fh:
        fh.write(line + "\n")
    print(line[:220], flush=True)


print(f"[*] sniffing 30 s for {PHONE} ...")
sniff(filter=f"host {PHONE}", prn=handle, store=False, timeout=30)
print(f"[*] {len(rows)} packets -> {out}")
