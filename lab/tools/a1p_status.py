#!/usr/bin/env python3
"""Status of specific target functions / addresses between 24B156 and 27.3."""
from __future__ import annotations

import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M
import fixups2 as FX
import a1p_diff as D
import a1p_funcs as A

BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"


def enclosing(fs, va):
    best = None
    for n, r in fs.items():
        if r["va"] <= va < r["end"]:
            best = (n, r)
            break
    return best


def main(argv):
    m24, m27 = M.MachO(A.BIN24), M.MachO(BIN27)
    fx24, fx27 = FX.Fixups(A.BIN24), FX.Fixups(BIN27)
    f24, f27 = A.funcs(m24), A.funcs(m27)
    if len(argv) > 1 and argv[1] == "--va":
        for s in argv[2:]:
            va = int(s, 16)
            for tag, m, fs in (("24", m24, f24), ("27", m27, f27)):
                # try direct va and shifted by common text delta (0x2c0) is not assumed
                e = enclosing(fs, va)
                print(f"{tag} {va:#x}: {e[0] if e else None}  ({e[1]['va']:#x},{e[1]['size']:#x})" if e else f"{tag} {va:#x}: none")
        return 0
    pats = argv[1:] or ["."]
    rx = re.compile("|".join(pats))
    print(f"{'name':70s} {'24va':>12s} {'24sz':>8s} {'27va':>12s} {'27sz':>8s}  status")
    names = sorted(n for n in set(f24) | set(f27) if rx.search(n))
    for n in names:
        a, b = f24.get(n), f27.get(n)
        if not a or not b:
            print(f"{n[:70]:70s} {'-' if not a else hex(a['va']):>12s} {'-' if not a else hex(a['size']):>8s} {'-' if not b else hex(b['va']):>12s} {'-' if not b else hex(b['size']):>8s}  ONLY{'24' if a else '27'}")
            continue
        n24 = [x[1] for x in D.norm_func(m24, fx24, a["va"], a["size"])]
        n27 = [x[1] for x in D.norm_func(m27, fx27, b["va"], b["size"])]
        if n24 == n27:
            st = "IDENTICAL"
        else:
            st = f"DIFF ({sum(1 for x, y in zip(n24, n27) if x != y)} aligned / len {len(n24)} vs {len(n27)})"
        print(f"{n[:70]:70s} {a['va']:#12x} {a['size']:#8x} {b['va']:#12x} {b['size']:#8x}  {st}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
