"""Summarize unique SpringBoard ZStack 'Resolved Stack' blocks in a syslog JSONL."""
from __future__ import annotations

import json
import pathlib
import re
import sys
from collections import Counter

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

PATH = pathlib.Path(sys.argv[1])
T0 = sys.argv[2] if len(sys.argv) > 2 else ""
T1 = sys.argv[3] if len(sys.argv) > 3 else "99:99:99"

stacks: Counter[str] = Counter()
first_last: dict[str, list[str]] = {}
for raw in PATH.open(encoding="utf-8", errors="replace"):
    try:
        e = json.loads(raw)
    except Exception:  # noqa: BLE001
        continue
    msg = e.get("message") or ""
    if not msg.startswith("Resolved Stack"):
        continue
    ts = (e.get("ts") or "")[11:23]
    if not (T0 <= ts <= T1):
        continue
    key = re.sub(r"\s+", " ", msg).strip()
    stacks[key] += 1
    first_last.setdefault(key, [ts, ts])[1] = ts

print(f"{len(stacks)} unique stacks, {sum(stacks.values())} blocks in {T0}..{T1}")
for key, n in stacks.most_common():
    a, b = first_last[key]
    print(f"\n== x{n}  {a} .. {b}")
    print(key)
