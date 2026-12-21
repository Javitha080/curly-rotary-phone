"""Range-extract a single ZIP member from a 24B156/24C69 restore IPSW.

Usage:
  python lab/tools/ipsw_fetch_member.py --index lab/snapshots/ipsw-index-20261207-232912.json \
      --member Firmware/all_flash/DeviceTree.d53gap.im4p --out lab/pulled/ipsw-24B156
"""
from __future__ import annotations

import argparse
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import ipsw_range_extract as ire


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--index", required=True)
    ap.add_argument("--url")
    ap.add_argument("--member", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--list", action="store_true")
    args = ap.parse_args()

    if args.url:
        url, total = args.url, None
    else:
        idx = json.loads(pathlib.Path(args.index).read_text(encoding="utf-8"))
        url, total = idx["url"], idx.get("size")
    ire.URL = url
    ire.OUT = pathlib.Path(args.out)
    if total is None:
        total = ire.get_total()
    entries = ire.parse_central_dir(total)
    if args.list:
        for n in sorted(entries):
            if "DeviceTree" in n or "iBoot" in n or "LLB" in n or "Firmware" in n:
                print(n, entries[n])
        return 0
    if args.member not in entries:
        print("member not found", file=sys.stderr)
        return 2
    p = ire.extract(entries, args.member)
    print("saved", p)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
