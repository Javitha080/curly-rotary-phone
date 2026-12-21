#!/usr/bin/env python3
"""Data-pointer xref scanner with register tracking for arm64 Mach-O.

usage: python a1p_ptrrefs.py <bin> <hexva[=name]> [...]
Reports code sites that materialise or load from a target VA, including
`adrp xN,#page` + `ldr xT,[xN,#off]` slot accesses and adrp+ldr+add chains.
"""
from __future__ import annotations

import bisect
import os
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M  # noqa: E402
import fixups as F  # noqa: E402


def main(argv):
    if len(argv) < 3:
        print(__doc__)
        return 2
    binpath = argv[1]
    targets = {}
    for a in argv[2:]:
        va, name = a.split("=", 1) if "=" in a else (a, "")
        targets[int(va, 16)] = name

    m = M.MachO(binpath)
    sec = next(s for s in m.sections if s["name"] == "__text")
    tva, tsize = sec["addr"], sec["size"]
    code = m.data[sec["offset"]:sec["offset"] + tsize]
    syms = sorted((a, n) for a, n in m.sym_by_addr.items())
    addrs = [a for a, _ in syms]

    def owner(pc):
        i = bisect.bisect_right(addrs, pc) - 1
        if i >= 0:
            return f"{syms[i][1]}+0x{pc - syms[i][0]:x}"
        return "?"

    hits = {t: [] for t in targets}
    regs: dict[str, int | None] = {}

    def hit(tgt, pc, how):
        if tgt in hits:
            hits[tgt].append((pc, how))

    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    for ins in md.disasm(code, tva):
        mn, ops = ins.mnemonic, ins.op_str
        parts = [p.strip() for p in ops.split(",")] if ops else []
        if mn == "adrp" and len(parts) == 2:
            try:
                regs[parts[0]] = int(parts[1].lstrip("#"), 16)
            except ValueError:
                regs[parts[0]] = None
        elif mn in ("add", "sub") and len(parts) == 3 and parts[2].startswith("#"):
            base = regs.get(parts[1])
            try:
                imm = int(parts[2].lstrip("#"), 16)
            except ValueError:
                imm = None
            if base is not None and imm is not None:
                val = base + imm if mn == "add" else base - imm
                regs[parts[0]] = val
                hit(val, ins.address, f"{mn} addr @ {owner(ins.address)}")
            else:
                regs[parts[0]] = None
        elif mn == "mov" and len(parts) == 2:
            if parts[1] in regs:
                regs[parts[0]] = regs[parts[1]]
            elif parts[1].startswith("#"):
                try:
                    regs[parts[0]] = int(parts[1].lstrip("#"), 16)
                except ValueError:
                    regs[parts[0]] = None
            else:
                regs[parts[0]] = None
        elif mn == "ldr" and len(parts) >= 2 and "[" in parts[1]:
            base_reg = parts[1][1:].split("]")[0].split(",")[0].strip()
            base = regs.get(base_reg)
            imm = 0
            if "," in parts[1]:
                try:
                    imm = int(parts[1].split(",")[1].strip().lstrip("#"), 16)
                except ValueError:
                    imm = 0
            if base is not None:
                addr = base + imm
                hit(addr, ins.address, f"ldr from {addr:#x} @ {owner(ins.address)}")
                info = F.slot(addr) if 0 <= addr < 0x200000000 else None
                if info and isinstance(info[1], int):
                    val = info[1]
                    regs[parts[0]] = val
                    hit(val, ins.address, f"ldr value {val:#x} @ {owner(ins.address)}")
                else:
                    regs[parts[0]] = None
            else:
                regs[parts[0]] = None
        elif mn in ("str", "stp", "stur", "strb", "strh", "st", "stlr", "stxr"):
            continue
        elif mn.startswith("b") or mn in ("ret", "retab", "blr", "br", "cbz", "cbnz", "tbz", "tbnz"):
            if mn in ("bl",):
                for r in list(regs):
                    if r in ("x0", "x1", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9", "x10",
                             "x11", "x12", "x13", "x14", "x15", "x16", "x17", "x18", "w0", "w1",
                             "w2", "w3", "w4", "w5", "w6", "w7", "w8"):
                        regs[r] = None
            else:
                regs.clear()
        else:
            # any other instruction writing to a register unknown -> invalidate dst
            if parts and parts[0] and parts[0][0] in "xw" and parts[0][1:].isdigit():
                regs[parts[0]] = None

    for t, name in targets.items():
        print(f"== {name or '?'} @ {t:#x} ==")
        seen = set()
        for pc, how in hits[t]:
            if (pc, how) in seen:
                continue
            seen.add((pc, how))
            print(f"   {pc:#x}  {how}")
        if not hits[t]:
            print("   (none)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
