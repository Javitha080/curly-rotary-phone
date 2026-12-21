"""Dump raw response text of selected token-probe steps."""
from __future__ import annotations

import json
import sys
from pathlib import Path

snap = Path(sys.argv[1] if len(sys.argv) > 1 else
            "lab/snapshots/token-probe-20261210-090924.json")
want = set(sys.argv[2:]) or {"3", "5", "7", "9", "11"}
s = json.loads(snap.read_text(encoding="utf-8"))

for st in s["steps"]:
    if str(st["i"]) not in want:
        continue
    print(f"===== [{st['i']}] {st['label']} =====")
    print(st["resp"])
    print()
