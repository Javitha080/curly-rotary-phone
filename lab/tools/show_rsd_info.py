import json
import glob
import os

p = sorted(glob.glob(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\snapshots\rsd-info-*.json"))[-1]
d = json.load(open(p, encoding="utf-8"))
print("file:", p)
print("keys:", list(d.keys()))
for k, v in d.items():
    if k.lower() in ("services", "service_list"):
        print(f"\n{k}: {len(v)} entries")
        continue
    s = json.dumps(v, default=str)
    print(f"\n{k}: {s[:600]}")
