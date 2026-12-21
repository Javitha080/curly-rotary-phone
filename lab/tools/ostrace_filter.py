"""Stream-filter the 3.14GB unifiedlog JSONL on D: for hactivation-related
message records, write matches to C:, then delete the big file to reclaim
the full D: drive."""
from __future__ import annotations

import os
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

C.setup_console()

SRC = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ostrace-full.jsonl")
DST = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\ostrace-hactivate.jsonl")
NEEDLES = [
    "should_hactivate",
    "hactivate",
    "Mobile Activation Startup",
    "BrickState",
    "Unbrick requested",
    "Device is hactivated",
]


def main() -> int:
    if not SRC.exists():
        print(f"[!] missing {SRC}")
        return 1
    kept = 0
    total = 0
    with SRC.open("r", encoding="utf-8", errors="replace") as fin, DST.open(
        "w", encoding="utf-8"
    ) as fout:
        for line in fin:
            total += 1
            if any(n in line for n in NEEDLES):
                fout.write(line)
                kept += 1
    src_size = SRC.stat().st_size
    print(f"[+] scanned {total} lines ({src_size/1e9:.2f} GB), kept {kept} -> {DST}")
    SRC.unlink()
    print(f"[+] deleted {SRC} (freed {src_size/1e9:.2f} GB on D:)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
