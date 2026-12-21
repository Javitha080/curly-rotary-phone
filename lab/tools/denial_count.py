"""Count gesture-denial / CC-NC policy lines in a syslog JSONL time window."""
from __future__ import annotations

import json
import pathlib
import sys
from collections import Counter

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

PATH = pathlib.Path(sys.argv[1])
T0 = sys.argv[2]
T1 = sys.argv[3]

PATS = (
    "lockscreen suppresses CC",
    "suppresses CC",
    "Notification Center isn't allowed",
    "NotificationCenter isn't allowed",
    "system gestures aren't allowed",
    "Control Center isn't allowed",
    "not allowed at this time",
    "not allowed at all",
    "suppress",
)

counts: Counter[str] = Counter()
first: dict[str, tuple[str, str]] = {}
lines: list[tuple[str, str]] = []

for raw in PATH.open(encoding="utf-8", errors="replace"):
    try:
        e = json.loads(raw)
    except Exception:  # noqa: BLE001
        continue
    ts = (e.get("ts") or "")[11:23]
    if not (T0 <= ts <= T1):
        continue
    msg = e.get("message") or ""
    hit = [p for p in PATS if p in msg]
    if not hit:
        continue
    counts[hit[0]] += 1
    first.setdefault(hit[0], (ts, msg[:180]))
    if "SpringBoard" in (e.get("image") or ""):
        lines.append((ts, msg[:200]))

print("counts:")
for k, v in counts.most_common():
    print(f"  {v:>4}  {k}")
print("\nfirst examples:")
for k, (ts, msg) in first.items():
    print(f"  {ts}  {msg}")
print(f"\nSpringBoard suppression lines: {len(lines)}")
for ts, msg in lines[:80]:
    print(f"  {ts}  {msg}")
