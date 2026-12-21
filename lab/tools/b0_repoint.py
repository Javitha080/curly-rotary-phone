"""B0a -- repoint hardcoded 192.168.8.102 -> 192.168.8.102 in lab\\tools\\*.py.
Only rewrites the stale host literal; skips record_craft* and lab/decomp.
Reports per-file replacement counts. Reversible (literal swap only).
"""
from __future__ import annotations

import pathlib
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

OLD = "192.168.8.102"
NEW = "192.168.8.102"
ROOT = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\tools")

total_files = 0
total_hits = 0
for f in sorted(ROOT.glob("*.py")):
    if f.name.startswith("record_craft"):
        continue
    txt = f.read_text(encoding="utf-8", errors="replace")
    if OLD not in txt:
        continue
    n = txt.count(OLD)
    f.write_text(txt.replace(OLD, NEW), encoding="utf-8")
    total_files += 1
    total_hits += n
    print(f"  {f.name}: {n}")

print(f"\nREPOINTED {total_hits} literals in {total_files} files -> {NEW}")

# verify none remain
left = []
for f in sorted(ROOT.glob("*.py")):
    if f.name.startswith("record_craft"):
        continue
    if OLD in f.read_text(encoding="utf-8", errors="replace"):
        left.append(f.name)
print("remaining .108 files:", left or "NONE")
