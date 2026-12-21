"""Extract all mobileactivationd lines from mini-1B JSONL: subsystem
distribution + whether mad's OWN subsystem messages exist, and the
startup-window messages around the container-lookup burst."""
from __future__ import annotations

import json
import pathlib
import sys
from collections import Counter

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

C.setup_console()

SRC = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\mini-1B.jsonl")
OUT = C.LOGS / "mini-1B-mad-lines.txt"
MAD_PU = "1B30A5F35D61318E9F5FE94720749F85"


def main() -> int:
    subs: Counter[str] = Counter()
    mad_lines: list[dict] = []
    total = 0
    with SRC.open("r", encoding="utf-8", errors="replace") as f:
        for line in f:
            total += 1
            try:
                rec = json.loads(line)
            except Exception:  # noqa: BLE001
                continue
            proc_uuid = str(rec.get("process_uuid", ""))
            proc = str(rec.get("process", ""))
            is_mad = proc_uuid == MAD_PU or "mobileactivationd" in proc
            if is_mad:
                subs[str(rec.get("subsystem", "")) + " | " + str(rec.get("library", ""))] += 1
                mad_lines.append(rec)

    print(f"[+] total={total} mad_lines={len(mad_lines)}")
    print("=== mad subsystem/library distribution ===")
    for k, v in subs.most_common(30):
        print(f"{v:6d}  {k}")

    # print mad's own subsystem lines (com.apple.mobileactivationd*)
    own = [r for r in mad_lines if "mobileactivationd" in str(r.get("subsystem", ""))]
    print(f"\n=== mad-own-subsystem lines: {len(own)} ===")
    for r in own[:20]:
        print(f"[{r.get('timestamp')}] {r.get('subsystem')} :: {str(r.get('message'))[:200]}")

    # startup window: earliest mad timestamps
    mad_lines.sort(key=lambda r: r.get("time", 0))
    print("\n=== earliest 25 mad lines (startup window) ===")
    for r in mad_lines[:25]:
        msg = str(r.get("message", ""))[:160]
        print(f"[{r.get('timestamp')}] pid={r.get('pid')} {r.get('subsystem','')} :: {msg}")

    with OUT.open("w", encoding="utf-8") as f:
        for r in mad_lines:
            f.write(json.dumps({k: r.get(k) for k in ("timestamp", "pid", "subsystem", "category", "process", "message", "raw_message")}) + "\n")
    print(f"\n[+] {len(mad_lines)} mad lines -> {OUT}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
