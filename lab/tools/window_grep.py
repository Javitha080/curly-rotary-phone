"""Window filter over a syslog JSONL: process + keyword + time range."""
from __future__ import annotations

import json
import pathlib
import re
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

PATH = pathlib.Path(sys.argv[1])
PROCS = tuple(sys.argv[2].split(","))
PATTERN = re.compile(sys.argv[3])
T0 = sys.argv[4] if len(sys.argv) > 4 else ""
T1 = sys.argv[5] if len(sys.argv) > 5 else "99:99:99"
LIMIT = int(sys.argv[6]) if len(sys.argv) > 6 else 200

n = 0
for raw in PATH.open(encoding="utf-8", errors="replace"):
    try:
        e = json.loads(raw)
    except Exception:  # noqa: BLE001
        continue
    msg = e.get("message") or ""
    img = (e.get("image") or "").rsplit("/", 1)[-1]
    ts = (e.get("ts") or "")[11:23]
    if not (T0 <= ts <= T1):
        continue
    if PROCS and not any(k in img for k in PROCS):
        continue
    if not PATTERN.search(msg):
        continue
    print(f"{ts} {img[:26]:<26} | {msg[:400]}")
    n += 1
    if n >= LIMIT:
        break
print(f"-- {n}")
