import json
import pathlib
import re

p = pathlib.Path("lab/logs/syslog-20261207-185707.jsonl")
needles = ("WebSheet", "websheet", "captive", "Captive", "ReportCrash", "crash", "Crash",
           "SIG", "EXC_", "terminated", "Terminated", "jetsam", "Jetsam")
rows = []
for line in p.read_text(encoding="utf-8").splitlines():
    if not line.strip():
        continue
    try:
        r = json.loads(line)
    except Exception:
        continue
    msg = r.get("message", "")
    if any(n in msg for n in needles):
        rows.append((r.get("ts", ""), r.get("image", "").split("/")[-1], r.get("pid"), msg))
print("rows:", len(rows))
seen = set()
for ts, img, pid, msg in rows:
    key = (img, msg[:90])
    if key in seen:
        continue
    seen.add(key)
    print(f"{ts} {img}[{pid}] {msg[:260]}")
