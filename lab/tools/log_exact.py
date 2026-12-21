"""Exact, case-sensitive, message-only search over a syslog JSONL."""
from __future__ import annotations

import json
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
terms = sys.argv[2:]
if not terms:
    raise SystemExit("usage: log_exact.py <jsonl> <term> [term ...]")

n = 0
for raw in path.open(encoding="utf-8", errors="replace"):
    try:
        e = json.loads(raw)
    except Exception:  # noqa: BLE001
        continue
    msg = e.get("message") or ""
    hit = next((t for t in terms if t in msg), None)
    if hit is None:
        continue
    hms = (e.get("ts") or "")[11:23]
    short = (e.get("image") or "").rsplit("/", 1)[-1]
    print(f"{hms} {short}[{e.get('pid', '?')}] {msg[:360]}")
    n += 1
print(f"-- {n} matches")
