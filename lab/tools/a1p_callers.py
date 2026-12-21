#!/usr/bin/env python3
"""List direct bl callers of a function VA in 24B156 / 27.3, with enclosing function."""
from __future__ import annotations

import os
import sys
import struct

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M
import a1p_funcs as A

BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"


def text_ranges(m: M.MachO):
    # find __TEXT,__text section via macho_tool section list if available
    secs = getattr(m, "sections", None)
    return secs


def iter_bl(code: bytes, base: int):
    for i in range(0, len(code) - 4 + 1, 4):
        w = struct.unpack_from("<I", code, i)[0]
        if (w & 0x7C000000) in (0x14000000, 0x94000000):  # B / BL imm26
            imm = w & 0x03FFFFFF
            if imm & 0x02000000:
                imm -= 0x04000000
            yield base + i, base + i + imm * 4


def enclosing(fs, va):
    for n, r in fs.items():
        if r["va"] <= va < r["end"]:
            return n, r
    return None, None


def main():
    targets = [int(x, 16) for x in sys.argv[1:]]
    for tag, path in (("24", A.BIN24), ("27", BIN27)):
        m = M.MachO(path)
        fs = A.funcs(m)
        # __text range from functions: use min va, max end
        lo = min(r["va"] for r in fs.values())
        hi = max(r["end"] for r in fs.values())
        print(f"== {tag} text {lo:#x}..{hi:#x}")
        code = m.read(lo, hi - lo)
        for at, tgt in iter_bl(code, lo):
            if tgt in targets:
                n, r = enclosing(fs, at)
                print(f"  target {tgt:#x} <- call at {at:#x} in {n} ({r['va']:#x}+{at - r['va']:#x})" if n
                      else f"  target {tgt:#x} <- call at {at:#x} (no func)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
