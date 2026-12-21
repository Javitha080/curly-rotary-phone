#!/usr/bin/env python3
"""Annotated disasm range with adrp/add/ldr data refs resolved to strings/symbols.

usage: a1p_annot2.py <24|27> <lo> <hi>
"""
from __future__ import annotations

import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M
import fixups2 as FX
import a1p_diff as D
import a1p_funcs as A
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"


def main():
    tag = sys.argv[1]
    lo, hi = int(sys.argv[2], 16), int(sys.argv[3], 16)
    path = A.BIN24 if tag == "24" else BIN27
    m = M.MachO(path)
    fx = FX.Fixups(path)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    code = m.read(lo, hi - lo) or b""
    pages: dict[str, int] = {}
    for ins in md.disasm(code, lo):
        mn, ops = ins.mnemonic, ins.op_str
        ann = ""
        if mn == "adrp":
            parts = [p.strip() for p in ops.split(",")]
            if len(parts) == 2 and parts[1].startswith("#"):
                pages[parts[0]] = int(parts[1].lstrip("#"), 16)
        elif mn == "add" and len(ops.split(",")) == 3:
            parts = [p.strip() for p in ops.split(",")]
            dst, src, imm = parts
            if src in pages and imm.startswith("#"):
                va = pages[src] + int(imm.lstrip("#"), 16)
                try:
                    d = D.describe_va(m, fx, va)
                except Exception as e:  # noqa: BLE001
                    d = f"err {e}"
                ann = f"  ; {va:#x} {d}"
                pages[dst] = va
        elif mn in ("ldr", "ldrb", "ldrh", "ldrsw", "str", "stp", "ldp", "ldur") and "[" in ops:
            mm = re.search(r"\[(\w+)(?:,\s*#(0x[0-9a-f]+))?\]", ops)
            if mm and mm.group(1) in pages:
                va = pages[mm.group(1)] + int(mm.group(2) or "0", 16)
                try:
                    d = D.describe_va(m, fx, va)
                except Exception as e:  # noqa: BLE001
                    d = f"err {e}"
                ann = f"  ; {va:#x} {d}"
                # dereference slot to cfstring/class symbol
                if "slot_" in d or d.startswith("data:"):
                    pass
        if mn in ("bl", "b", "b.eq", "b.ne", "b.hi", "b.lo", "b.hs", "b.ls", "b.gt", "b.ge", "b.lt", "b.le",
                  "cbz", "cbnz", "tbz", "tbnz", "blraa", "blr") and "#0x" in ops:
            tok = ops.split(",")[-1].strip().lstrip("#")
            try:
                tgt = int(tok, 16)
            except ValueError:
                tgt = 0
            if tgt:
                nm = m.stub_name(tgt) or m.sym_by_addr.get(tgt) or ""
                if nm:
                    ann = f"  ; -> {nm}"
        if mn in ("bl",) and "#0x" in ops:
            tok = ops.split(",")[-1].strip().lstrip("#")
            try:
                tgt = int(tok, 16)
            except ValueError:
                tgt = 0
            if tgt:
                nm = m.stub_name(tgt) or m.sym_by_addr.get(tgt) or ""
                if nm:
                    ann = f"  ; -> {nm}"
        print(f"{ins.address:#012x}  {ins.bytes.hex():<8} {mn:<8} {ops}{ann}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
