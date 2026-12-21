"""Find the device's own IP/SSID in a captured syslog."""
import json
import pathlib
import re
import sys

root = pathlib.Path(__file__).resolve().parents[2]
path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else root / "lab" / "logs" / "netstate-20261208-010458.jsonl"
rows = [json.loads(x)["line"] for x in path.read_text(encoding="utf-8").splitlines() if x.strip()]
print("lines", len(rows))
pats = ("SSID", "ssid", "BSSID", "bssid", "IP address", "ip address", "IPv4 address",
        "Router", "router", "DHCP", "dhcp", "192.168.", "10.", "172.")
seen = set()
for line in rows:
    if not any(p in line for p in pats):
        continue
    key = re.sub(r"0x[0-9a-f]+|\d{2}:\d{2}:\d{2}", "", line)[:120]
    if key in seen:
        continue
    seen.add(key)
    print(line[:300])
