"""Scan mini-1B-v2.jsonl (reparse with uuidtext junction) for the hactivation
dump and count remaining unresolved-string records. stdout only."""
from __future__ import annotations

import pathlib
import sys

SRC = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\mini-1B-v2.jsonl")
NEEDLES = [
    "should_hactivate",
    "hactivate",
    "Mobile Activation Startup",
    "Unbrick requested",
    "Device is hactivated",
    "Buddy Activate",
    "is_devfused",
    "eff-prod",
    "prod-ap",
    "setupd",
    "FactoryActivated",
]
MAX_SHOW = 60


def main() -> int:
    if not SRC.exists():
        print("[!] v2 missing")
        return 1
    total = 0
    failed = 0
    hits: list[str] = []
    mad_lines: list[str] = []
    with SRC.open("r", encoding="utf-8", errors="replace") as f:
        for line in f:
            total += 1
            if "Failed to get string message" in line:
                failed += 1
            if "mobileactivationd" in line and len(mad_lines) < 200:
                mad_lines.append(line.rstrip()[:600])
            if any(n in line for n in NEEDLES) and len(hits) < MAX_SHOW:
                hits.append(line.rstrip()[:900])
    print(f"total records: {total}")
    print(f"failed-string records: {failed}")
    print(f"needle hits: {len(hits)}")
    for h in hits:
        print("HIT:", h)
    out = SRC.parent / "mini-1B-v2-mad-lines.txt"
    out.write_text("\n".join(mad_lines) + "\n", encoding="utf-8")
    print(f"[+] mad lines -> {out} ({len(mad_lines)})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
