import json
import pathlib

p = sorted(pathlib.Path("lab/snapshots").glob("ma-withsession-fuzz-*.json"))[-1]
d = json.loads(p.read_text(encoding="utf-8"))
print(p.name)
print("albert:", d.get("albert"))
for c in d["cases"]:
    print(f"{c['label']:<26} {c['innermost'][:90]}  alive={c.get('alive')} "
          f"crash={len(c.get('crash_lines') or [])}")
