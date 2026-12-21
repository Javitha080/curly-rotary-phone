import json
import pathlib

p = sorted(pathlib.Path("lab/snapshots").glob("ma-sig-probe-*.json"))[-1]
d = json.loads(p.read_text(encoding="utf-8"))
print(p.name)
for c in d["cases"]:
    print(f"{c['label']:<40} {c['innermost']}")
