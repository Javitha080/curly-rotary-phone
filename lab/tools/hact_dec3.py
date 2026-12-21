"""Page-scan ADRP refs to hactivation strings + find BL callers of
_use_hactivation (0x1002ec654), dump containing functions."""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

P = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
d = open(P, 'rb').read()

# segment map (from prior run): __TEXT fileoff=0 vmsize=3997696 @ 0x100000000
TEXT_VA, TEXT_OFF, TEXT_SZ = 0x100000000, 0, 3997696
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

def adrp_target(ip, w):
    if (w & 0x9F000000) != 0x90000000:
        return None
    immlo = (w >> 29) & 0x3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    return (ip & ~0xFFF) + (imm << 12)

PAGES = {
    0x1003b8000: 'short-circuit-log-string-page',
    0x1003b7000: 'allow-hactivation/hactivateoff page',
    0x1003be000: 'DisableHactivation page',
    0x1003bec00: 'hactivationEnabled-key page',
}
region = d[TEXT_OFF:TEXT_OFF+TEXT_SZ]

print("== ADRP to target pages ==")
for o in range(0, len(region)-4, 4):
    w = struct.unpack_from('<I', region, o)[0]
    t = adrp_target(TEXT_VA+o, w)
    if t in PAGES:
        ip = TEXT_VA+o
        # show following 6 insns
        seq = []
        for insn in md.disasm(region[o:o+28], ip):
            seq.append(f"{insn.mnemonic} {insn.op_str}")
        print(f"  {hex(ip)} -> {hex(t)} [{PAGES[t]}] :: " + " ; ".join(seq))

print("\n== BL callers of _use_hactivation (0x1002ec654) ==")
TARGET = 0x1002ec654
callers = []
for o in range(0, len(region)-4, 4):
    w = struct.unpack_from('<I', region, o)[0]
    if (w & 0xFC000000) == 0x94000000:  # BL
        imm26 = w & 0x03FFFFFF
        if imm26 & 0x02000000:
            imm26 -= 0x04000000
        tgt = TEXT_VA + o + (imm26 << 2)
        if tgt == TARGET:
            callers.append(TEXT_VA+o)

print(f"callers: {len(callers)}")
for ip in callers:
    print(f"\n--- caller {hex(ip)} ---")
    o = ip - TEXT_VA
    a = max(0, o-0xC0); b = min(TEXT_SZ, o+0x100)
    for insn in md.disasm(region[a:b], TEXT_VA+a):
        mark = "  <<<" if insn.address == ip else ""
        print(f"  {hex(insn.address)}  {insn.mnemonic:8s} {insn.op_str}{mark}")
