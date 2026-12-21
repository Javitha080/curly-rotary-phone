#!/usr/bin/env python3
"""Print detail blocks from a1p_diffsift_out.txt for selected function names.

usage: python a1p_siftdump.py <sift_out> <name-substr> [name-substr...]
       python a1p_siftdump.py <sift_out> --min-kept N   # all with kept >= N
"""
from __future__ import annotations

import re
import sys

HEAD = re.compile(r"^### (.+?)  \((\d+) kept / (\d+) total groups\)")


def blocks(path):
    cur = None
    for line in open(path, encoding="utf-8"):
        line = line.rstrip("\n")
        m = HEAD.match(line)
        if m:
            if cur:
                yield cur
            cur = dict(name=m.group(1), kept=int(m.group(2)), total=int(m.group(3)), lines=[line])
        elif cur is not None:
            if line.startswith("====") or line.startswith("== "):
                continue
            cur["lines"].append(line)
    if cur:
        yield cur


def main(argv):
    if len(argv) < 3:
        print(__doc__)
        return 2
    bs = list(blocks(argv[1]))
    if argv[2] == "--min-kept":
        n = int(argv[3])
        sel = [b for b in bs if b["kept"] >= n]
    else:
        want = argv[2:]
        sel = [b for b in bs if any(w.lower() in b["name"].lower() for w in want)]
    for b in sel:
        print("\n".join(b["lines"]))
        print("=" * 72)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
