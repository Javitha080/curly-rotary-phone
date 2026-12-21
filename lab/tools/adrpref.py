"""Find ADRP+ADD (and ADRP+LDR) references to a target VA in __TEXT."""
from __future__ import annotations

import struct
import sys

import qdis

target = int(sys.argv[1], 16)
tpage = target & ~0xFFF
toff = target & 0xFFF

raw = qdis.RAW
hits = []
for name, vm, vs, fo, fs in qdis.SEG:
    if name != "__TEXT":
        continue
    data = raw[fo:fo + fs]
    # decode adrp at each 4-byte boundary
    adrp_at = {}
    for i in range(0, len(data) - 8, 4):
        insn = struct.unpack_from("<I", data, i)[0]
        if (insn & 0x9F000000) != 0x90000000:
            continue
        immlo = (insn >> 29) & 3
        immhi = (insn >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= (1 << 21)
        pc = vm + i
        page = pc + (imm << 12)
        rd = insn & 0x1F
        adrp_at[i] = (page, rd)
    for i, (page, rd) in adrp_at.items():
        if page != tpage:
            continue
        for j in (i + 4, i + 8):
            if j + 4 > len(data):
                continue
            insn2 = struct.unpack_from("<I", data, j)[0]
            # ADD Xd, Xn, #imm12
            if (insn2 & 0xFFC00000) == 0x91000000:
                rn = (insn2 >> 5) & 0x1F
                imm12 = (insn2 >> 10) & 0xFFF
                if rn == rd and imm12 == toff:
                    hits.append((vm + i, "add", vm + j))
            # LDR Xt, [Xn, #imm12]
            if (insn2 & 0xFFC00000) == 0xF9400000:
                rn = (insn2 >> 5) & 0x1F
                imm12 = (insn2 >> 10) & 0xFFF
                if rn == rd and imm12 == toff:
                    hits.append((vm + i, "ldr", vm + j))

print("target 0x%x refs=%d" % (target, len(hits)))
for h in hits:
    print("  adrp@0x%x %s@0x%x" % h)
