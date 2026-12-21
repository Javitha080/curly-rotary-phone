"""Track mobileactivationd pid mentions over the fuzz capture."""
import json
import pathlib
import re

root = pathlib.Path(__file__).resolve().parents[1]
path = sorted((root / "logs").glob("ma-record-fuzz-*.jsonl"))[-1]
rows = [json.loads(x) for x in path.read_text(encoding="utf-8").splitlines() if x.strip()]
pat = re.compile(r"mobileactivationd(?:\([^)]*\))?\[(\d+)\]")
seen = []
for r in rows:
    for pid in pat.findall(r["line"]):
        if not seen or seen[-1][0] != pid:
            seen.append((pid, r["line"][:90]))
print("pid transitions:")
for pid, line in seen:
    print(" ", pid, line)
print("total lines", len(rows))
