#!/usr/bin/env python3
"""Dump raw bytes/words at VA for inspection."""
import struct
import sys

sys.path.insert(0, r"lab\tools")
import macho_tool as M
import a1p_funcs as A

path = sys.argv[1]
if path == "24":
    path = A.BIN24
elif path == "27":
    path = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"
m = M.MachO(path)
va = int(sys.argv[2], 16)
n = int(sys.argv[3], 16) if len(sys.argv) > 3 else 0x40
b = m.read(va, n)
for i in range(0, len(b), 4):
    w = struct.unpack_from("<I", b, i)[0]
    print(f"{va + i:#x}  {w:#010x}  {w}")
