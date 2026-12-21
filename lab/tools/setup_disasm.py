#!/usr/bin/env python3
"""Disassemble a range of Setup.app and annotate string / CFString references.

    python lab/tools/setup_disasm.py 0x100030850 220
"""
from __future__ import annotations

import json
import os
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M

HERE = os.path.dirname(os.path.abspath(__file__))
BIN = os.path.join(HERE, "..", "..", "analysis", "rootfs_extract", "Applications",
                   "Setup.app", "Setup")
CACHE = os.path.join(HERE, "..", "analysis", "setup_strxref.json")


def main(argv) -> int:
    if len(argv) < 2:
        print(__doc__)
        return 1
    start = int(argv[1], 16)
    count = int(argv[2]) if len(argv) > 2 else 120
    g = json.load(open(CACHE, encoding="utf-8"))
    strings = {}
    for k, v in g["cstrings"].items():
        strings[int(k, 16)] = v
    for k, v in g["cfstrings"].items():
        strings[int(k, 16)] = f'CFSTR("{v}")'

    m = M.MachO(BIN)
    text = next(s for s in m.sections if s["name"] == "__text")
    base = text["addr"]
    blob = m.read(base, text["size"])
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = False

    regs: dict[str, int] = {}
    shown = 0
    offset = start - base
    if offset < 0 or offset >= len(blob):
        print("address outside __text")
        return 1
    code = blob[offset:]
    for insn in md.disasm(code, start):
        note = ""
        ops = [p.strip() for p in insn.op_str.split(",")]
        if insn.mnemonic == "adrp" and len(ops) == 2:
            try:
                regs[ops[0]] = int(ops[1].lstrip("#"), 16)
            except ValueError:
                pass
        elif insn.mnemonic == "add" and len(ops) == 3 and ops[1] in regs:
            try:
                tgt = regs[ops[1]] + int(ops[2].lstrip("#"), 16)
            except ValueError:
                tgt = None
            if tgt in strings:
                note = f"  ; {strings[tgt]!r}"
        elif insn.mnemonic in ("ldr", "ldrb", "ldrh", "ldrsw") and len(ops) >= 2:
            if ops[0] in regs and "[" in insn.op_str:
                try:
                    slot = int(insn.op_str.split("#")[1].rstrip("]"), 16)
                    slot = regs[ops[0]] + slot
                    if slot in strings:
                        note = f"  ; {strings[slot]}"
                    else:
                        raw = m.read(slot, 8)
                        if raw and len(raw) == 8:
                            ptr = struct.unpack("<Q", raw)[0] & 0x7FFFFFFFFFF
                            cand = 0x100000000 + ptr
                            if cand in strings:
                                note = f"  ; -> {strings[cand]}"
                except (IndexError, ValueError):
                    pass
        print(f"{insn.address:#x}  {insn.mnemonic:<8}{insn.op_str}{note}")
        shown += 1
        if shown >= count:
            break
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
