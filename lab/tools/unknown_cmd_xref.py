"""Find xrefs to 'Received unknown command' (cstring 0x1003b6578) and dump
the dispatch-fallback + registration gating code.
"""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
data = open(BIN, "rb").read()
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

TARGET = 0x1003b6578


def find_adrp_targets(page_lo, page_hi):
    """Return list of (va, rd, page) for adrp whose page in [page_lo,page_hi)."""
    out = []
    text = data[:0x400000]
    for off in range(0, len(text) - 4, 4):
        w = struct.unpack_from("<I", text, off)[0]
        if (w & 0x9F000000) != 0x90000000:
            continue
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= (1 << 21)
        pc = 0x100000000 + off
        page = (pc & ~0xFFF) + (imm << 12)
        if page_lo <= page < page_hi:
            out.append((pc, w & 0x1F, page))
    return out


adrp_list = find_adrp_targets(0x1003b6000, 0x1003b7000)
print(f"adrp to 0x1003b6xxx: {len(adrp_list)}")

hits = []
for pc, rd, page in adrp_list:
    off = pc - 0x100000000
    w2 = struct.unpack_from("<I", data, off + 4)[0]
    if (w2 & 0xFFC00000) == 0x91000000:
        imm12 = (w2 >> 10) & 0xFFF
        rn = (w2 >> 5) & 0x1F
        rd2 = w2 & 0x1F
        if rn == rd and rd2 == rd and page + imm12 == TARGET:
            hits.append(pc)

print("adrp+add sites for 0x1003b6578:", [hex(h) for h in hits])

enc = (0x1003b6578 - 0x100000000) | (0x0008000000000000)
pat = struct.pack("<Q", enc)
j = data.find(pat)
cf_hits = []
while j >= 0:
    cf_hits.append(0x100000000 + j)
    j = data.find(pat, j + 1)
print("cfstring structs -> cstring:", [hex(c) for c in cf_hits])


def dump(va, n=160, label=""):
    print(f"\n=== {label} {va:#x} ===")
    code = data[va - 0x100000000: va - 0x100000000 + n * 4]
    for ins in md.disasm(code, va):
        print(f"  {ins.address:#x}: {ins.mnemonic}\t{ins.op_str}")


for h in hits:
    dump(max(0x100000000, h - 0x40), 60, "raise-site context")

for cf in cf_hits:
    adrp2 = find_adrp_targets(cf & ~0xFFF, (cf & ~0xFFF) + 0x1000)
    for pc, rd, page in adrp2:
        off = pc - 0x100000000
        w2 = struct.unpack_from("<I", data, off + 4)[0]
        if (w2 & 0xFFC00000) == 0x91000000:
            imm12 = (w2 >> 10) & 0xFFF
            rn = (w2 >> 5) & 0x1F
            if rn == rd and page + imm12 == cf:
                print(f"\ncfstring {cf:#x} used at {pc:#x}")
                dump(max(0x100000000, pc - 0x30), 50, "cfstring use context")
