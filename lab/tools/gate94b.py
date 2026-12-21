"""gate94b -- raw backward dump around PAC sites to find x17 materialization.

Print last 40 insns before each PAC site in site-C fn + 0x1002d3f88 fn,
highlighting any write to x17 (movz/movk/adrp/add/ldr/mov).
Evidence: lab/logs/gate94b-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []

SITES = [0x1001A7F84, 0x1001A8040, 0x1001A813C, 0x1001A8178,
         0x1001A81EC, 0x1001A823C, 0x1001A8290,
         0x1002D40C0, 0x1002D40EC, 0x1002D4144]

for site in SITES:
    L.append(f"## site {hex(site)}")
    rows = []
    va = site
    for _ in range(44):
        o = m.vm_to_off(va)
        if o is None:
            va -= 4
            continue
        ins = next(iter(md.disasm(data[o:o + 4], va)), None)
        if ins is None:
            va -= 4
            continue
        hi = ""
        # any write to x17?
        ops = [x.strip() for x in ins.op_str.split(",")]
        writes17 = ins.mnemonic in ("mov", "movz", "movk", "movn", "adrp",
                                    "add", "ldr", "ldrsw", "eor", "orr",
                                    "and") and ops and ops[0] == "x17"
        if writes17:
            hi = "  ; <<< x17 write"
        rows.append((va, f"{hex(va)}: {ins.mnemonic:8s} {ins.op_str}{hi}"))
        va -= 4
    for _, r in reversed(rows):
        L.append("  " + r)

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate94b-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    print(ln[:240])
