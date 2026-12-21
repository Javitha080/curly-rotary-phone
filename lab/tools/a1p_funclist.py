#!/usr/bin/env python3
"""List functions in [lo,hi) for 24/27 with size and VA."""
import sys

sys.path.insert(0, r"lab\tools")
import macho_tool as M
import a1p_funcs as A

BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"
lo = int(sys.argv[1], 16) if len(sys.argv) > 1 else 0
hi = int(sys.argv[2], 16) if len(sys.argv) > 2 else 0xFFFFFFFFFFFFFFFF
for tag, path in (("24", A.BIN24), ("27", BIN27)):
    fs = A.funcs(M.MachO(path))
    print(f"== {tag}")
    for n, r in sorted(fs.items(), key=lambda kv: kv[1]["va"]):
        if lo <= r["va"] < hi:
            print(f"  {r['va']:#x}  sz={r['size']:#x}  {n}")
