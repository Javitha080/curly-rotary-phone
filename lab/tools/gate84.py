"""gate84 -- debug import-call mechanism.

1. count bl in __TEXT, how many stub_got() resolves at all
2. find every adrp/ldr referencing the SecKeyVerifySignature GOT page
   (0x1003fa8c8) -> print the 6-insn window = the real call sequence
3. print raw words at a known bl target to inspect the stub pattern
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import fixups  # noqa: E402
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

TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]
L.append(f"__TEXT {hex(TSTART)}..{hex(TEND)} size={hex(TEND-TSTART)}")

GOT = 0x1003FA8C8  # _SecKeyVerifySignature
PAGE = GOT & ~0xFFF
IMM = GOT & 0xFFF

# scan whole binary (all segments) for adrp to that page
hits = []
for s in m.segments:
    sn = s.get("segname") or s.get("name")
    va, off, sz = s["vmaddr"], s["fileoff"], s["filesize"]
    # adrp xd, #imm  = 1xx10000 immlo(2) immhi(19) Rd(5) with op 0x90000000 mask
    for i in range(0, sz - 4, 4):
        w = struct.unpack_from("<I", data, off + i)[0]
        if (w & 0x9F000000) != 0x90000000:
            continue
        rd = w & 0x1F
        immhi = (w >> 5) & 0x7FFFF
        immlo = (w >> 29) & 0x3
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= 1 << 21
        page = (va + i) & ~0xFFF
        tgt = page + (imm << 12)
        if tgt == PAGE:
            hits.append((sn, va + i, rd, off + i))

L.append(f"[1] adrp -> page {hex(PAGE)}: {len(hits)} hits")
for sn, va, rd, fo in hits[:20]:
    win = []
    for k in range(6):
        o = fo + 4 * k
        ins = next(iter(md.disasm(data[o:o + 4], va + 4 * k)), None)
        if ins:
            win.append(f"{hex(va+4*k)}: {ins.mnemonic} {ins.op_str}")
    L.append(f"  {sn} {hex(va)} rd=x{rd}:")
    for wrow in win:
        L.append("      " + wrow)

# bl census over __TEXT
bl_n = 0
resolved = 0
first_bl = []
va = TSTART
while va < TEND:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    w = struct.unpack_from("<I", data, o)[0]
    if (w & 0xFC000000) == 0x94000000:
        bl_n += 1
        if len(first_bl) < 8:
            first_bl.append(va)
    va += 4
L.append(f"[2] bl count in __TEXT: {bl_n}")
for b in first_bl:
    # dump target stub pattern
    imm = struct.unpack_from("<I", data, m.vm_to_off(b))[0] & 0x3FFFFFF
    if imm & 0x2000000:
        imm -= 0x4000000
    tgt = b + imm * 4
    rows = []
    for k in range(5):
        o = m.vm_to_off(tgt + 4 * k)
        ins = next(iter(md.disasm(data[o:o + 4], tgt + 4 * k)), None)
        if ins:
            rows.append(f"{ins.mnemonic} {ins.op_str}")
    L.append(f"  bl {hex(b)} -> {hex(tgt)}: {rows}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate84-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    print(ln[:300])
