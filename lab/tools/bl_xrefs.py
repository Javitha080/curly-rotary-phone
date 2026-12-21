#!/usr/bin/env python3
"""List BL call sites targeting an address (default: Setup.app).

    python lab/tools/bl_xrefs.py 0x10004dbdc [binary]
"""
from __future__ import annotations

import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M

HERE = os.path.dirname(os.path.abspath(__file__))
DEFAULT = os.path.join(HERE, "..", "..", "analysis", "rootfs_extract", "Applications",
                       "Setup.app", "Setup")


def main(argv) -> int:
    target = int(argv[1], 16)
    path = argv[2] if len(argv) > 2 else DEFAULT
    m = M.MachO(path)
    text = next(s for s in m.sections if s["name"] == "__text")
    blob = m.read(text["addr"], text["size"])
    base = text["addr"]
    hits = []
    for off in range(0, len(blob) - 3, 4):
        w = struct.unpack_from("<I", blob, off)[0]
        if (w & 0xFC000000) != 0x94000000:
            continue
        imm = w & 0x03FFFFFF
        if imm & (1 << 25):
            imm -= 1 << 26
        pc = base + off
        if pc + imm * 4 == target:
            hits.append(pc)
    for h in hits:
        print(f"{h:#x}")
    print(f"--- {len(hits)} callers of {target:#x} ---")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
