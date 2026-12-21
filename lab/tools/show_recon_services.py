import json
import glob

p = sorted(glob.glob(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\snapshots\ui-lock-recon-*.json"))[-1]
d = json.load(open(p, encoding="utf-8"))
print("file:", p)
print(json.dumps(d.get("services", {}), indent=1)[:5000])
