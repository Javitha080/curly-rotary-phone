#!/usr/bin/env python3
"""Locate x28 setup in _verify_ucrt (24/27) and resolve [x28,#0x40]/[x28,#0xd8]."""
from __future__ import annotations

import os
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M
import fixups2 as FX
import a1p_funcs as A

BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"
MD = Cs(CS_ARCH_ARM64, CS_MODE_ARM)


def scan(tag, path, fva, fsz):
    m = M.MachO(path)
    code = m.read(fva, fsz)
    print(f"== {tag} _verify_ucrt {fva:#x} sz={fsz:#x}")
    for i in MD.disasm(code, fva):
        s = f"{i.mnemonic} {i.op_str}"
        if "x28," in s or "x28]" in s and i.mnemonic in ("ldr", "str"):
            if s.startswith("ldr") or s.startswith("add") or s.startswith("adrp") or s.startswith("mov"):
                print(f"  {i.address:#x}  {s}")


def main():
    scan("24", A.BIN24, 0x1002da638, 0x1028)
    scan("27", BIN27, 0x1002da6c8, 0x1028)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
