"""Dump full SpringBoardFoundation 'Resolved Stack' blocks and scene-stack text."""
from __future__ import annotations

import json
import pathlib
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

P = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\syslog-20261210-213159.jsonl"
)
NEEDLES = ("Resolved Stack", "Current stage tree", "Topmost Value Sources")

n = 0
for raw in P.open(encoding="utf-8", errors="replace"):
    try:
        e = json.loads(raw)
    except Exception:  # noqa: BLE001
        continue
    msg = e.get("message") or ""
    if not any(k in msg for k in NEEDLES):
        continue
    hms = (e.get("ts") or "")[11:23]
    img = (e.get("image") or "").rsplit("/", 1)[-1]
    print(f"===== {hms} {img}[{e.get('pid', '?')}]")
    print(msg)
    n += 1
print(f"-- {n} blocks")
