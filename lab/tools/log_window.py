import json
import sys
import glob
import os

path = sorted(glob.glob(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\syslog-20261210-*.jsonl"))[-1]
lo = sys.argv[1] if len(sys.argv) > 1 else "21:33:26"
hi = sys.argv[2] if len(sys.argv) > 2 else "21:33:31"
pat = sys.argv[3].lower() if len(sys.argv) > 3 else None

print("file:", path)
n = 0
for raw in open(path, encoding="utf-8", errors="replace"):
    try:
        e = json.loads(raw)
    except Exception:
        continue
    ts = e.get("ts") or ""
    hms = ts[11:19]
    if not (lo <= hms <= hi):
        continue
    img = (e.get("image") or "").lower()
    msg = e.get("message") or ""
    if pat and pat not in img and pat not in msg.lower():
        continue
    if any(k in img for k in ("corebrightness", "libedr", "powerlog", "coloursensor", "backboardhid")):
        continue
    n += 1
    print(f"{hms} {e.get('image','?')}[{e.get('pid','?')}] {msg[:260]}")
    if n > 400:
        print("...")
        break
print("--", n)
