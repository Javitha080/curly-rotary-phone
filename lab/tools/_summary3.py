"""Print the handle-activation parser rows only."""
import json
import pathlib
import collections

root = pathlib.Path(__file__).resolve().parents[1]
p = json.loads((root / "snapshots" / "ma-parser-20261207-185846.json").read_text(encoding="utf-8"))
counts = collections.Counter()
for r in p.get("rows", []):
    case = str(r.get("case", ""))
    if case.startswith("tunnel1"):
        continue
    counts[r.get("kind")] += 1
    detail = " ".join(str(r.get("detail", "")).split())
    print(f"{case:<34} {str(r.get('kind')):<11} {detail[:150]}")
print("kinds", dict(counts))
print("counts-meta", p.get("counts"), "final", p.get("final_state"))
