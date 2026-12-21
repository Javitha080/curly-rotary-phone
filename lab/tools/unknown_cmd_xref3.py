"""Find code referencing the cfstring struct whose cstring field is at
0x1003ee2b8 ('Received unknown command: %@'), identify the fallback site,
then dump the surrounding function to see how dispatch lookup works.
"""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
data = open(BIN, "rb").read()
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

PTR_LOC = 0x1003ee2b8
# cfstring struct = {isa, ptr, length}: ptr at +8 => struct at -8; also check -0/-0x10
print("struct context:")
for delta in (-16, -8, 0, 8, 16):
    v = struct.unpack_from("<Q", data, PTR_LOC - 0x100000000 + delta)[0]
    print(f"  {PTR_LOC + delta:#x}: {v:#018x}")

PAGE = 0x1003ee000

def adrp_to(page_lo, page_hi):
    out = []
    for off in range(0, 0x3d0000 - 4, 4):
        w = struct.unpack_from("<I", data, off)[0]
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

refs = []
for pc, rd, page in adrp_to(PAGE, PAGE + 0x1000):
    off = pc - 0x100000000
    w2 = struct.unpack_from("<I", data, off + 4)[0]
    # add imm
    if (w2 & 0xFFC00000) == 0x91000000:
        imm12 = (w2 >> 10) & 0xFFF
        rn = (w2 >> 5) & 0x1F
        rd2 = w2 & 0x1F
        if rn == rd and rd2 == rd and page + imm12 in (PTR_LOC, PTR_LOC - 8, PTR_LOC - 16):
            refs.append(("add", pc, page + imm12))
    # ldr imm (ptr load)
    if (w2 & 0xFFC00000) == 0xF9400000:
        imm12 = ((w2 >> 10) & 0xFFF) * 8
        rn = (w2 >> 5) & 0x1F
        if rn == rd and page + imm12 in (PTR_LOC, PTR_LOC - 8, PTR_LOC - 16):
            refs.append(("ldr", pc, page + imm12))

print("\nrefs:", [(t, hex(p), hex(l)) for t, p, l in refs])

def dump(va, n, label):
    print(f"\n=== {label} {va:#x} ===")
    code = data[va - 0x100000000: va - 0x100000000 + n * 4]
    for ins in md.disasm(code, va):
        print(f"  {ins.address:#x}: {ins.mnemonic}\t{ins.op_str}")

for t, pc, loc in refs:
    # walk back to function prologue (pacibsp)
    fstart = pc
    for i in range(0, 0x800, 4):
        w = struct.unpack_from("<I", data, pc - 0x100000000 - i)[0]
        if w == 0xD503237F:  # pacibsp
            fstart = pc - i
            break
    print(f"\nref {t} at {pc:#x}; function start ~{fstart:#x}")
    dump(max(0x100000000, pc - 0x60), 80, "ref context")
