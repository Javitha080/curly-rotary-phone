#!/usr/bin/env python3
"""Sift a1p_diff output: drop pure source-line-number (mov w1,#imm) and
mov w-register-only renumber noise, report remaining groups per function.

usage: python a1p_diffsift.py <diff_log> [out_file]
"""
from __future__ import annotations

import re
import sys

RE_FUNC = re.compile(r"^### (.+?): DIFF\s+24@(0x[0-9a-f]+) sz=(0x[0-9a-f]+)\s+27@(0x[0-9a-f]+) sz=(0x[0-9a-f]+)")
RE_LINE = re.compile(r"^\s*[+-] (?:24|27) 0x[0-9a-f]+: (.*)$")
LINE_MOV = re.compile(r"^mov w1, #0x[0-9a-f]+$")
PURE_REG = re.compile(r"^mov [xw]\d+, [xw]\d+$")


def parse(path):
    blocks = []
    cur = None
    for raw in open(path, encoding="utf-8"):
        s = raw.rstrip("\n")
        m = RE_FUNC.match(s)
        if m:
            cur = dict(name=m.group(1), hdr=m.groups(), groups=[])
            blocks.append(cur)
            continue
        if s.startswith("### ") or s.startswith("; ---"):
            cur = None
            continue
        if cur is None:
            continue
        mm = RE_LINE.match(s)
        if not mm:
            continue
        sign = s.lstrip()[0]
        cur["groups"].append((sign, mm.group(1).strip()))
    # group runs of same sign, then pair a '-' run with an immediately
    # following '+' run into one diff hunk
    out = []
    for b in blocks:
        runs = []
        for sign, txt in b["groups"]:
            if not runs or runs[-1][0] != sign:
                runs.append([sign, []])
            runs[-1][1].append(txt)
        gs = []
        i = 0
        while i < len(runs):
            sign, txts = runs[i]
            if sign == "-":
                plus = []
                if i + 1 < len(runs) and runs[i + 1][0] == "+":
                    plus = runs[i + 1][1]
                    i += 1
                gs.append([txts, plus])
            else:
                gs.append([[], txts])
            i += 1
        b["opcodes"] = gs
    return blocks


def interesting(gs):
    """Return kept groups (minus, plus) after dropping line-number-only pairs."""
    kept = []
    for a, bb in gs:
        if a and bb and all(LINE_MOV.match(x) for x in a) and all(LINE_MOV.match(x) for x in bb):
            continue
        kept.append((a, bb))
    return kept


def main(argv):
    if len(argv) < 2:
        print(__doc__)
        return 2
    blocks = parse(argv[1])
    out = open(argv[2], "w", encoding="utf-8") if len(argv) > 2 else sys.stdout
    rows = []
    for b in blocks:
        kept = interesting(b["opcodes"])
        rows.append((len(kept), len(b["opcodes"]), b, kept))
    rows.sort(key=lambda r: -r[0])
    print(f"== {len(blocks)} DIFF functions, kept-groups ranking ==", file=out)
    for nk, nt, b, kept in rows:
        print(f"{nk:4d}/{nt:<4d} {b['name']}", file=out)
    print("\n\n== details ==", file=out)
    for nk, nt, b, kept in rows:
        if nk == 0:
            continue
        print(f"\n### {b['name']}  ({nk} kept / {nt} total groups)  hdr={b['hdr']}", file=out)
        for a, bb in kept:
            for x in a:
                print(f"  - {x}", file=out)
            for x in bb:
                print(f"  + {x}", file=out)
    if out is not sys.stdout:
        out.close()
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
