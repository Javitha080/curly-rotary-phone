#!/usr/bin/env python3
"""Dump annotated disassembly of a function range with call targets and surrounding context.

usage: python a1p_ctx.py <24|27> <name-or-va> [hex_start hex_end]
"""
from __future__ import annotations

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M
import a1p_funcs as A
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"


def annotate(m: M.MachO, va: int, size: int):
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    code = m.read(va, size) or b""
    rows = []
    for ins in md.disasm(code, va):
        mn, ops = ins.mnemonic, ins.op_str
        ann = ""
        if mn in ("bl", "b", "b.eq", "b.ne", "b.hi", "b.lo", "b.hs", "b.ls", "b.gt", "b.ge",
                  "b.lt", "b.le", "cbz", "cbnz", "tbz", "tbnz", "blr") and "#0x" in ops:
            tok = ops.split(",")[-1].strip().lstrip("#")
            try:
                tgt = int(tok, 16)
            except ValueError:
                tgt = None
            if tgt:
                nm = m.stub_name(tgt) or m.sym_by_addr.get(tgt)
                if nm:
                    ann = f"  -> {nm}"
                elif va <= tgt < va + size:
                    ann = f"  L+0x{tgt - va:x}"
                else:
                    ann = f"  ext:{tgt:#x}"
        rows.append(f"{ins.address:#012x}  {ins.bytes.hex():<8} {mn:<8} {ops}{ann}")
    return rows


def main(argv):
    if len(argv) < 3:
        print(__doc__)
        return 2
    tag = argv[1]
    m = M.MachO(A.BIN24 if tag == "24" else BIN27)
    fs = A.funcs(m)
    key = argv[2]
    if key in fs:
        va, size = fs[key]["va"], fs[key]["size"]
    else:
        va = int(key, 16)
        size = int(argv[3], 16) if len(argv) > 3 else 0x200
    rows = annotate(m, va, size)
    if len(argv) > 3 and key in fs:
        lo, hi = int(argv[3], 16), int(argv[4], 16)
        rows = [r for r in rows if lo <= int(r[:12], 16) < hi]
    print(f"; {key} {tag} va={va:#x} size={size:#x}")
    print("\n".join(rows))
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
