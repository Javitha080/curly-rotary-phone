"""Summarize distinct Resolved Stack shapes from the stack dump."""
from __future__ import annotations

import collections
import pathlib
import re
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

t = pathlib.Path("lab/logs/stack-dump.txt").read_text(encoding="utf-8", errors="replace")
blocks = t.split("=====")[1:]
shapes: collections.Counter = collections.Counter()
first_ts: dict[tuple, str] = {}
for b in blocks:
    head = b.splitlines()[0].strip()
    ts = head.split()[0]
    body = b
    # stack-element names in order
    names = re.findall(r"^\s*(?:\+\+)?([A-Za-z][A-Za-z0-9_.-]*):", body, re.M)
    # keep only lines inside the stack bracket
    key = tuple(n for n in names)
    shapes[key] += 1
    first_ts.setdefault(key, ts)

for key, cnt in shapes.most_common(12):
    print(cnt, first_ts[key], " | ".join(key))

print("\n-- distinct 'ownsHomeGesture' targets:")
ohg = collections.Counter(re.findall(r"ownsHomeGesture: ([A-Za-z]+)", t))
print(dict(ohg))

print("\n-- distinct suppressed bundles:")
sup = collections.Counter(re.findall(r"suppressedBundles: ([A-Za-z0-9_. ,-]+?);", t))
print(dict(sup))
