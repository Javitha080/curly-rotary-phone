"""List BL/B call sites targeting an address in mobileactivationd."""
from __future__ import annotations

import struct
import sys

import qdis

TARGETS = [int(x, 16) for x in sys.argv[1:]]
hits = {t: [] for t in TARGETS}

raw = qdis.RAW
for name, vm, vs, fo, fs in qdis.SEG:
    if name != "__TEXT":
        continue
    data = raw[fo:fo + fs]
    for i in range(0, len(data) - 4, 4):
        insn = struct.unpack_from("<I", data, i)[0]
        op = insn & 0xFC000000
        if op != 0x94000000 and op != 0x14000000:  # BL, B
            continue
        imm = insn & 0x03FFFFFF
        if imm & 0x02000000:
            imm -= 0x04000000
        pc = vm + i
        tgt = pc + imm * 4
        if tgt in hits:
            hits[tgt].append(pc)

for t in TARGETS:
    print("target 0x%x callers=%d" % (t, len(hits[t])))
    for c in hits[t]:
        print("  0x%x" % c)
