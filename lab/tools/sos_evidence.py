"""Hardcoded exact-phrase evidence extract from the 21:31-21:37 syslog capture."""
from __future__ import annotations

import json
import pathlib
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

P = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\syslog-20261210-213159.jsonl")
TERMS = [
    "send home button state",
    "Home button pressed",
    "Activation State Changed",
    "Check Activation!",
    "isActivated =",
    "SOS",
    "Emergency",
    "switcher does not own",
    "ownsHomeGesture",
    "suppressedBundles",
    "HomeScreen",
]

n = 0
for raw in P.open(encoding="utf-8", errors="replace"):
    try:
        e = json.loads(raw)
    except Exception:  # noqa: BLE001
        continue
    msg = e.get("message") or ""
    hit = next((t for t in TERMS if t in msg), None)
    if hit is None:
        continue
    hms = (e.get("ts") or "")[11:23]
    img = (e.get("image") or "").rsplit("/", 1)[-1]
    print(f"{hms} {img}[{e.get('pid', '?')}] {msg[:340]}")
    n += 1
print(f"-- {n} matches")
