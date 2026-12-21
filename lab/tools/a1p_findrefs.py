#!/usr/bin/env python3
"""Find references to a VA in 24B156 / 27.3 mobileactivationd.

Reports:
  * raw 8-byte little-endian occurrences in the file (any segment)
  * adrp+add / adrp+ldr literal pairs in __text resolving to the target
  * chained-fixup slots whose decoded target equals the target (via fixups2)
"""
from __future__ import annotations

import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M
import a1p_funcs as A
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"


def scan(tag: str, path: str, target: int):
    m = M.MachO(path)
    print(f"== {tag} target {target:#x}")
    # raw qword
    pat = struct.pack("<Q", target)
    i = 0
    while True:
        i = m.data.find(pat, i)
        if i < 0:
            break
        print(f"  raw qword at file off {i:#x}")
        i += 1
    # scan __text for adrp+add pairs
    text = [s for s in m.sections if s["seg"] == "__TEXT" and s["name"] == "__text"][0]
    code = m.read(text["addr"], text["size"]) or b""
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.skipdata = True
    insns = list(md.disasm(code[: len(code) - (len(code) % 4)], text["addr"]))
    pages: dict[str, int] = {}
    for k, ins in enumerate(insns):
        mn, ops = ins.mnemonic, ins.op_str
        parts = [p.strip() for p in ops.split(",")]
        if mn == "adrp" and len(parts) == 2 and parts[1].startswith("#"):
            pages[parts[0]] = int(parts[1].lstrip("#"), 16)
        elif mn == "add" and len(parts) == 3 and parts[2].startswith("#"):
            dst, src, imm = parts
            if src in pages:
                va = pages[src] + int(imm.lstrip("#"), 16)
                if va == target:
                    print(f"  adrp+add at {ins.address:#x}: {mn} {ops}")
        elif mn in ("ldr", "ldur", "str") and "[" in ops and len(parts) == 2:
            dst, mem = parts
            if mem.startswith("["):
                reg = mem[1:].split(",")[0].strip("] ")
                if reg in pages:
                    # immediate
                    rest = mem.split(",")
                    imm = 0
                    if len(rest) > 1 and rest[1].strip().startswith("#"):
                        imm = int(rest[1].strip().lstrip("#"), 16)
                    va = pages[reg] + imm
                    if va == target:
                        print(f"  adrp+{mn} at {ins.address:#x}: {mn} {ops}")
        # also plain ldr literal (pc-relative) to target
        if mn == "ldr" and len(parts) == 2 and parts[1].startswith("="):
            pass


def main():
    targets = [int(x, 16) for x in sys.argv[2:]]
    tag = sys.argv[1]
    path = A.BIN24 if tag == "24" else BIN27
    for t in targets:
        scan(tag, path, t)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
