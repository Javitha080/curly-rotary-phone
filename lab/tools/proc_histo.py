"""Process histogram for one syslog JSONL."""
from __future__ import annotations

import collections
import json
import pathlib
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

path = pathlib.Path(sys.argv[1])
c: collections.Counter[str] = collections.Counter()
first = last = None
for raw in path.open(encoding="utf-8", errors="replace"):
    try:
        e = json.loads(raw)
    except Exception:  # noqa: BLE001
        continue
    img = (e.get("image") or "").rsplit("/", 1)[-1]
    c[img] += 1
    ts = e.get("ts") or ""
    first = first or ts
    last = ts
print("span", first, "->", last)
print(len(c), "images")
for k, v in c.most_common(40):
    print(v, k)
