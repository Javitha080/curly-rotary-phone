#!/usr/bin/env python3
"""Inspect the _OowSGu / _CTEvaluateICDPFederation normaliser oddities."""
from __future__ import annotations

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M
import fixups2 as FX
import a1p_funcs as A
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN24 = A.BIN24
BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"


def main():
    m24, m27 = M.MachO(BIN24), M.MachO(BIN27)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    print("== symbols near _OowSGu ==")
    for va in (0x10009aa7c,):
        for tag, m in (("24", m24), ("27", m27)):
            syms = sorted((v, n, t) for (n, t, s, d, v) in m.symbols if v and abs(v - va) < 0x400)
            print(tag, [(hex(v), n, hex(t)) for v, n, t in syms if n in ("_OowSGu",) or abs(v - va) < 0x80])
            print(tag, "_OowSGu section:", m.section_of(va))
    print("\n== disasm at _OowSGu diff sites (24 and 27) ==")
    sites = [0x100135734, 0x100282e88, 0x100282ebc, 0x1002835bc, 0x100283b38, 0x100283b78, 0x1002840a4, 0x100284904]
    for va in sites:
        for tag, m in (("24", m24), ("27", m27)):
            rows = M.disasm(m, va - 12, 8)
            print(f"-- {tag} @ {va:#x} sec={m.section_of(va)}")
            print(M.fmt(m, rows))
        b24 = m24.read(va, 4)
        b27 = m27.read(va, 4)
        print("   bytes equal:", b24 == b27, b24.hex() if b24 else None, b27.hex() if b27 else None)

    print("\n== _CTEvaluateICDPFederation 24/27 ==")
    for tag, m, va in (("24", m24, 0x100347d14), ("27", m27, 0x100347fd4)):
        print(f"-- {tag}")
        print(M.fmt(m, M.disasm(m, va, 0xec // 4)))
        # print the CFString/objc data around the add target
        print("   section of add target:", m.section_of(0x1003ec480 if tag == "24" else 0x1003ec480))
    print("24 0x1003ec480:", m24.read(0x1003ec480, 0x40).hex())
    print("27 0x1003ec480:", m27.read(0x1003ec480, 0x40).hex())
    fx24, fx27 = FX.Fixups(BIN24), FX.Fixups(BIN27)
    for tag, m, fx in (("24", m24, fx24), ("27", m27, fx27)):
        for sec in m.sections:
            if sec["seg"] == "__DATA_CONST" and sec["addr"] <= 0x1003ec480 < sec["addr"] + sec["size"]:
                pass
        print(tag, "section_of 0x1003ec480:", m.section_of(0x1003ec480), "slot:", fx.slot(0x1003ec480) if fx.va2off(0x1003ec480) else None)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
