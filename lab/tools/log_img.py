import json
import sys
import glob

path = sorted(glob.glob(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\syslog-20261210-*.jsonl"))[-1]
lo, hi = sys.argv[1], sys.argv[2]
imgs = [s.lower() for s in (sys.argv[3].split(",") if len(sys.argv) > 3 else [])]
need = sys.argv[4].lower() if len(sys.argv) > 4 else None

out = []
for raw in open(path, encoding="utf-8", errors="replace"):
    try:
        e = json.loads(raw)
    except Exception:
        continue
    hms = (e.get("ts") or "")[11:19]
    if not (lo <= hms <= hi):
        continue
    img = (e.get("image") or "")
    low = img.lower()
    if imgs and not any(i in low for i in imgs):
        continue
    msg = e.get("message") or ""
    if need and need not in low and need not in msg.lower():
        continue
    out.append(f"{hms} {img.split('/')[-1]}[{e.get('pid','?')}] {msg[:300]}")

text = "\n".join(out)
sys.stdout.buffer.write(text.encode("utf-8", "replace"))
sys.stdout.buffer.write(f"\n-- {len(out)}\n".encode())
