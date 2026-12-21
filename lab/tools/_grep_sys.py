import json
import sys

path = sys.argv[1]
pats = [p.lower() for p in sys.argv[2].split(",")]
t_lo = sys.argv[3] if len(sys.argv) > 3 else ""
t_hi = sys.argv[4] if len(sys.argv) > 4 else "zz"
n = 0
for line in open(path, encoding="utf-8"):
    low = line.lower()
    if not any(p in low for p in pats):
        continue
    d = json.loads(line)
    ts = d.get("ts", "")
    if not (t_lo <= ts <= t_hi):
        continue
    n += 1
    if n > 100:
        print("...cap")
        break
    print(ts, d.get("pid"), d.get("image", "").split("/")[-1],
          "|", d.get("message", "")[:350].replace("\n", " / "))
print("total shown:", n)
