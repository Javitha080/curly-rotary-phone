"""Print offered-service lists from both matrix snapshots."""
import json

OLD = r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\snapshots\ld-startservice-matrix-20261212-100430.json"
NEW = r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\snapshots\ld-startservice-matrix-20261214-145954.json"

for tag, p in (("OLD 12/12", OLD), ("NEW 12/14", NEW)):
    d = json.load(open(p, encoding="utf-8"))
    print(f"== {tag} offered ({len(d.get('offered', []))}) ==")
    for s in d.get("offered", []):
        print("   ", s)
    print()

# also: verdict per offered row (rows with empty error)
new = json.load(open(NEW, encoding="utf-8"))
print("== NEW row verdicts for offered ==")
for r in new["rows"]:
    if r.get("service") in new.get("offered", []):
        print(f"   {r.get('service')}: ok={r.get('ok')} err={r.get('error')!r}")
