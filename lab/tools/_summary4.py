"""Full detail for selected parser rows."""
import json
import pathlib

root = pathlib.Path(__file__).resolve().parents[1]
p = json.loads((root / "snapshots" / "ma-parser-20261207-185846.json").read_text(encoding="utf-8"))
want = {"handle:empty-dict", "handle:string", "handle:activationinfo-list",
        "handle:activationinfo-str", "handle:deep-list", "session:bytes16",
        "handle:accounttoken-huge", "handle:buddyml"}
for r in p.get("rows", []):
    if r.get("case") in want:
        print("=" * 70)
        print(r.get("case"), r.get("kind"))
        print(r.get("detail"))
