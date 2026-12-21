"""List unique images and first message for one pid in a syslog JSONL."""
from __future__ import annotations

import json
import pathlib
import sys
from collections import Counter

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

PATH = pathlib.Path(sys.argv[1])
PID = int(sys.argv[2])

imgs: Counter[str] = Counter()
first_msg: dict[str, str] = {}
for raw in PATH.open(encoding="utf-8", errors="replace"):
    try:
        e = json.loads(raw)
    except Exception:  # noqa: BLE001
        continue
    if e.get("pid") != PID:
        continue
    img = e.get("image") or ""
    imgs[img] += 1
    first_msg.setdefault(img, (e.get("message") or "")[:160])

print(f"pid {PID}: {sum(imgs.values())} entries across {len(imgs)} images")
for img, n in imgs.most_common(20):
    print(f"{n:>6}  {img.rsplit('/', 1)[-1]:<40} {first_msg[img]}")
