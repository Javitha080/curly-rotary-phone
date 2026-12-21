"""Diff two ld-startservice-matrix snapshots (pre/post Trust)."""
import json

OLD = r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\snapshots\ld-startservice-matrix-20261212-100430.json"
NEW = r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\snapshots\ld-startservice-matrix-20261214-145954.json"

old = json.load(open(OLD, encoding="utf-8"))
new = json.load(open(NEW, encoding="utf-8"))


def flat(d, prefix=""):
    if isinstance(d, dict):
        for k, v in d.items():
            key = f"{prefix}.{k}" if prefix else str(k)
            if isinstance(v, (dict, list)):
                yield from flat(v, key)
            else:
                yield key, v
    elif isinstance(d, list):
        for i, it in enumerate(d):
            yield from flat(it, f"{prefix}[{i}]")


o, n = dict(flat(old)), dict(flat(new))
print(f"old entries {len(o)}  new entries {len(n)}")

changed = [(k, o[k], n[k]) for k in n if k in o and o[k] != n[k]]
newly = [(k, v) for k, v in n.items() if k not in o]
gone = [(k, v) for k, v in o.items() if k not in n]

print("== CHANGED ==")
for c in changed:
    print("  ", c)
print("== NEW KEYS ==")
for c in newly[:50]:
    print("  ", c)
print("== GONE ==")
for c in gone[:30]:
    print("  ", c)
