"""Filter timestamped jsonl log: python log_filter.py <file> <regex> [max] [min_t] [max_t]"""
import json
import re
import sys

path = sys.argv[1]
pat = re.compile(sys.argv[2], re.I)
mx = int(sys.argv[3]) if len(sys.argv) > 3 else 200
lo = float(sys.argv[4]) if len(sys.argv) > 4 else -1e9
hi = float(sys.argv[5]) if len(sys.argv) > 5 else 1e9

n = 0
for raw in open(path, encoding="utf-8", errors="replace"):
    raw = raw.strip()
    if not raw:
        continue
    try:
        ev = json.loads(raw)
    except Exception:
        continue
    if not (lo <= ev.get("t", 0) <= hi):
        continue
    if pat.search(ev.get("line", "")):
        n += 1
        print(f"[{ev.get('t', 0):7.2f}] {ev.get('line', '')[:300]}")
        if n >= mx:
            break
print(f"-- {n} matches")
