#!/usr/bin/env python3
"""Dump disasm windows around given VAs (24 or 27 binary)."""
from __future__ import annotations

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M
import a1p_funcs as A
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"


def annotate(m, va, size):
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    code = m.read(va, size) or b""
    for ins in md.disasm(code, va):
        ops = ins.op_str
        if ins.mnemonic in ("bl", "b", "b.eq", "b.ne", "b.hi", "b.lo", "b.hs", "b.ls", "b.gt", "b.ge", "b.lt", "b.le",
                            "cbz", "cbnz", "tbz", "tbnz") and "#0x" in ops:
            tok = ops.split(",")[-1].strip().lstrip("#")
            try:
                tgt = int(tok, 16)
            except ValueError:
                tgt = 0
            if tgt:
                nm = m.stub_name(tgt) or m.sym_by_addr.get(tgt) or ""
                if nm:
                    ops += f"  ; {nm}"
        print(f"{ins.address:#012x}  {ins.bytes.hex():<8} {ins.mnemonic:<8} {ops}")


def main():
    tag = sys.argv[1]
    m = M.MachO(A.BIN24 if tag == "24" else BIN27)
    before = int(sys.argv[2], 16)
    after = int(sys.argv[3], 16)
    for s in sys.argv[4:]:
        at = int(s, 16)
        print(f"--- {tag} around {at:#x}")
        annotate(m, at - before, before + after)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
