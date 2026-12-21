"""Extract SOS / scene-stack evidence from one syslog JSONL capture."""
from __future__ import annotations

import json
import pathlib
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

TERMS = [
    "SOS",
    "Emergency",
    "sosd",
    "SOSStatusManager",
    "TransientOverlay",
    "HomeButton",
    "ownsHomeGesture",
    "Resolved Stack",
    "Current stage tree",
    "CoverSheet",
    "suppressedBundles",
    "Activating Setup",
    "brick",
    "HomeScreen",
    "dismiss",
]
FULL = ("Resolved Stack", "Current stage tree")


def main() -> int:
    if len(sys.argv) < 2:
        raise SystemExit("usage: sos_analyze.py <jsonl>")
    path = pathlib.Path(sys.argv[1])
    n = 0
    for raw in path.open(encoding="utf-8", errors="replace"):
        try:
            e = json.loads(raw)
        except Exception:  # noqa: BLE001
            continue
        msg = e.get("message") or ""
        hit = next((t for t in TERMS if t in msg), None)
        if hit is None:
            continue
        ts = (e.get("ts") or "")
        hms = ts[11:23] if len(ts) > 23 else ts
        img = (e.get("image") or "").rsplit("/", 1)[-1]
        if any(f in msg for f in FULL):
            print(f"===== {hms} {img}[{e.get('pid', '?')}]")
            print(msg)
        else:
            print(f"{hms} {img}[{e.get('pid', '?')}] {msg[:360]}")
        n += 1
    print(f"-- {n} matches")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
