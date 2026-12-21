"""Print the full nested error chain from a token-probe snapshot."""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

snap = Path(sys.argv[1] if len(sys.argv) > 1 else
            "lab/snapshots/token-probe-20261210-090924.json")
s = json.loads(snap.read_text(encoding="utf-8"))

for st in s["steps"]:
    if st["label"].startswith("baseline"):
        continue
    r = st["resp"]
    descs = re.findall(r'NSLocalizedDescription = "([^"]+)"', r)
    codes = re.findall(r"Code=(-?\d+)", r)
    print(f"[{st['i']:2d}] {st['label']}")
    if descs:
        print("     " + "  ->  ".join(descs))
        print("     codes:", codes)
    else:
        print("     " + r[:400].replace("\n", " "))
    print()
