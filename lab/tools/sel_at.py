#!/usr/bin/env python3
"""Resolve the selector named by an arm64 stub's selref slot.

    python lab/tools/sel_at.py 0x1003b48f8 0x1003b7e30 ...
"""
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


def main(argv) -> int:
    m = M.MachO(BIN)
    for arg in argv[1:]:
        slot = int(arg, 16)
        raw = m.read(slot, 8)
        v = struct.unpack("<Q", raw)[0]
        # chained rebase: low 36 bits are the target offset (auth variants too)
        target = BASE + (v & 0x7FFFFFFFFFF)
        b = m.read(target, 200) or b""
        text = b.split(b"\0")[0].decode("utf-8", "replace")
        print(f"{slot:#x} -> {target:#x}  {text!r}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
