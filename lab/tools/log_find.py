"""Print syslog JSONL lines whose message/image contains any given substring."""
from __future__ import annotations

import json
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
terms = [t.lower() for t in sys.argv[2:]]
if not terms:
    raise SystemExit("usage: log_find.py <jsonl> <term> [term ...]")

n = 0
for raw in path.open(encoding="utf-8", errors="replace"):
    try:
        e = json.loads(raw)
    except Exception:  # noqa: BLE001
        continue
    msg = e.get("message") or ""
    img = e.get("image") or ""
    hay = (msg + "\n" + img).lower()
    if not any(t in hay for t in terms):
        continue
    hms = (e.get("ts") or "")[11:23]
    short = img.rsplit("/", 1)[-1]
    print(f"{hms} {short}[{e.get('pid', '?')}] {msg[:400]}")
    n += 1
print(f"-- {n} matches")
