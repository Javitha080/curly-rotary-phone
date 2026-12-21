#!/usr/bin/env python3
"""Resolve selector stubs by stub address (find selref slot inside stub)."""
from __future__ import annotations

import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M

HERE = os.path.dirname(os.path.abspath(__file__))
BIN = os.path.join(HERE, "..", "..", "analysis", "rootfs_extract", "Applications",
                   "Setup.app", "Setup")
BASE = 0x100000000


def resolve(m, stub: int) -> str:
    raw = m.read(stub, 40)
    text = raw
    # find adrp x1, page ; ldr x1, [x1, #imm]
    for i in range(0, 32, 4):
        w = struct.unpack_from("<I", text, i)[0]
        # adrp x1: 1x10000 ... Rd=1
        if (w & 0x9F00001F) == 0x90000001:
            immlo = (w >> 29) & 3
            immhi = (w >> 5) & 0x7FFFF
            imm = (immhi << 2) | immlo
            if imm & (1 << 20):
                imm -= 1 << 21
            page = (stub & ~0xFFF) + (imm << 12)
            nxt = struct.unpack_from("<I", text, i + 4)[0]
            if (nxt & 0xFFC00000) == 0xF9400000:
                imm12 = (nxt >> 10) & 0xFFF
                slot = page + imm12 * 8
                v = struct.unpack("<Q", m.read(slot, 8))[0]
                tgt = BASE + (v & 0x7FFFFFFFFFF)
                s = (m.read(tgt, 200) or b"").split(b"\0")[0].decode("utf-8", "replace")
                return f"{slot:#x} -> {s}"
    return "unresolved"


def main(argv) -> int:
    m = M.MachO(BIN)
    for a in argv[1:]:
        print(f"{a}: {resolve(m, int(a, 16))}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
