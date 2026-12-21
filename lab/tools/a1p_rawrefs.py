#!/usr/bin/env python3
"""Inspect raw-qword reference hits for dead-code reachability check."""
from __future__ import annotations

import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M
import fixups2 as FX
import a1p_funcs as A

BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"


def main():
    hits = {
        "24": ("0x100320c30", "0x10031fdf8", "0x100320b6c", "0x10031f7dc"),
    }
    for tag, path in (("24", A.BIN24), ("27", BIN27)):
        m = M.MachO(path)
        fx = FX.Fixups(path)
        print(f"== {tag} {path}")
        # list sections ranges
        secs = m.sections
        print("  sections:", [(s["seg"], s["name"], hex(s["addr"]), hex(s["offset"]), hex(s["size"])) for s in secs if s["name"] in ("__const", "__auth_const", "__data", "__data_const", "__text", "__oslogstring", "__cstring", "__objc_const")])
        targets = [0x100320c30, 0x10031fdf8, 0x100320b6c, 0x10031f7dc, 0x100323940, 0x100316eb0]
        raw = fx.raw
        for t in targets:
            pat = struct.pack("<Q", t)
            offs = []
            i = 0
            while True:
                i = raw.find(pat, i)
                if i < 0:
                    break
                offs.append(i)
                i += 1
            print(f"  target {t:#x}: file hits {[hex(x) for x in offs]}")
            for fo in offs:
                # find section
                hit = None
                for s in secs:
                    so = s.get("offset", 0)
                    sz = s.get("size", 0)
                    if so <= fo < so + sz:
                        hit = (s["seg"], s["name"], hex(s["addr"] + (fo - so)))
                        break
                ctx = raw[max(0, fo - 16):fo + 24]
                print(f"    file {fo:#x} sec={hit} ctx={ctx.hex()}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
