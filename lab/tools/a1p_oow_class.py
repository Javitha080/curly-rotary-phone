#!/usr/bin/env python3
"""Classify the differing 32-bit words inside the giant _OowSGu region (same VA/size)."""
from __future__ import annotations

import collections
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M
import a1p_funcs as A
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"
VA, SZ = 0x10009aa7c, 0x23c788


def one(md, code, va):
    ins = list(md.disasm(code, va, count=1))
    if not ins:
        return ("?", "")
    return (ins[0].mnemonic, ins[0].op_str)


def classif(mn):
    if mn in ("adrp",):
        return "pcrel-page"
    if mn in ("bl", "b", "b.eq", "b.ne", "b.hi", "b.lo", "b.hs", "b.ls", "b.mi", "b.pl",
              "b.vs", "b.vc", "b.gt", "b.ge", "b.lt", "b.le", "cbz", "cbnz", "tbz", "tbnz",
              "blr", "br", "braa", "brab", "ret", "retab"):
        return "branch"
    if mn in ("mov", "movz", "movk", "movn", "orr", "and", "eor", "add", "sub", "adds", "subs",
              "ldr", "str", "ldrb", "strb", "ldp", "stp", "madd", "mul", "cmp", "subs", "csel",
              "cset", "ccmp", "lsl", "lsr", "asr", "uxtb", "ubfx", "sbfx", "ands", "bic", "orn",
              "adrp", "adr"):
        return "imm/reg-op"
    return mn


def main():
    m24, m27 = M.MachO(A.BIN24), M.MachO(BIN27)
    a = m24.read(VA, SZ)
    b = m27.read(VA, SZ)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    pairs = collections.Counter()
    odd = []
    ndiff = 0
    for off in range(0, SZ, 4):
        w24, w27 = a[off:off + 4], b[off:off + 4]
        if w24 == w27:
            continue
        ndiff += 1
        mn24, op24 = one(md, w24, VA + off)
        mn27, op27 = one(md, w27, VA + off)
        k = (mn24 == mn27, classif(mn24), mn24, mn27)
        pairs[k] += 1
        if mn24 != mn27 or classif(mn24) == "imm/reg-op":
            if len(odd) < 60:
                odd.append((VA + off, mn24, op24, mn27, op27))
    print("differing words:", ndiff, "of", SZ // 4)
    print("== summary (same_mnemonic, class, mn24, mn27) ==")
    for k, v in pairs.most_common(40):
        print(f"{v:6d}  same={k[0]}  {k[1]:12s} {k[2]} -> {k[3]}")
    print("== sample odd ==")
    for va, m1, o1, m2, o2 in odd:
        print(f"{va:#x}: 24 {m1} {o1}   | 27 {m2} {o2}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
