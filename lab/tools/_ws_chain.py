"""Print which validation branch each HandleActivationInfoWithSession case hit."""
from __future__ import annotations

import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1] / "snapshots"
pat = sys.argv[1] if len(sys.argv) > 1 else "ma-withsession-record-*"
files = sorted(ROOT.glob(pat), key=lambda p: p.stat().st_mtime)
if not files:
    sys.exit(f"no snapshot matching {pat}")
d = json.loads(files[-1].read_text(encoding="utf-8"))
print("snapshot:", files[-1].name)

TAGS = (
    "factory certificates",
    "production certificates",
    "account token signature",
    "activation record certificate",
    "Could not find an activation record",
    "Input data is missing activation record",
    "Invalid input",
)
for c in d.get("cases", []):
    raw = c.get("raw", "")
    tags = [t for t in TAGS if t in raw]
    print(f"{c.get('label','')[:44]:46s} -> {tags}")

print()
print("=== FULL raw, first case ===")
print(d["cases"][0].get("raw", ""))
