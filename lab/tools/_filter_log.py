"""Filter a captured activation-watch jsonl for the processes that matter."""
import json
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
want = sys.argv[2].split(",") if len(sys.argv) > 2 else [
    "mobileactivationd", "MobileActivation", "albert", "Albert", "Setup",
]
rows = [json.loads(line)["line"] for line in path.read_text(encoding="utf-8").splitlines() if line.strip()]
print(f"total={len(rows)}")
hits = [r for r in rows if any(w in r for w in want)]
print(f"hits={len(hits)}")
for r in hits[-80:]:
    print("  " + r[:300])
