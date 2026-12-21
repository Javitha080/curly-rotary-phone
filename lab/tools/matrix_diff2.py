"""Per-service ok/fail comparison of the two matrix snapshots."""
import json

OLD = r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\snapshots\ld-startservice-matrix-20261212-100430.json"
NEW = r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\snapshots\ld-startservice-matrix-20261214-145954.json"

old = json.load(open(OLD, encoding="utf-8"))
new = json.load(open(NEW, encoding="utf-8"))


def rows(d):
    r = d.get("rows") or d.get("results") or []
    out = {}
    for it in r:
        name = it.get("service") or it.get("name")
        ok = it.get("ok", it.get("status"))
        err = it.get("error", "")
        out[name] = (ok, err)
    return out


o, n = rows(old), rows(new)
print(f"{'service':60s} {'old':6s} {'new':6s}")
for k in sorted(set(o) | set(n)):
    ov = o.get(k, ("<none>", ""))[0]
    nv = n.get(k, ("<none>", ""))[0]
    mark = "  <-- CHANGED" if ov != nv else ""
    if ov or nv:  # only show offered or changed
        print(f"{k:60s} {str(ov):6s} {str(nv):6s}{mark}")

print("\n== all changes (incl. error text) ==")
for k in sorted(set(o) & set(n)):
    if o[k] != n[k]:
        print(f"  {k}: {o[k]}  ->  {n[k]}")
