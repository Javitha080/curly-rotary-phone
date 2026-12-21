"""Disassemble _use_hactivation (0x1002ec654) + find xrefs to the
short-circuit log string and the allow-hactivation cstring."""
import struct, sys
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_IMM, ARM64_OP_MEM, ARM64_OP_REG

P = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
d = open(P, 'rb').read()
BASE = 0x100000000
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = False

def disasm(va, size, label):
    off = va - BASE
    print(f"\n===== {label} @ {hex(va)} ({size} bytes) =====")
    for insn in md.disasm(d[off:off+size], va):
        print(f"  {hex(insn.address)}  {insn.mnemonic:8s} {insn.op_str}")

# 1. _use_hactivation — disassemble a generous window
disasm(0x1002ec654, 0x200, "_use_hactivation")

# 2. cfstring-based xrefs: build map cstring_va -> [cfstring_va]
# __cfstring entries: 32-byte {isa, flags, ptr, length}; ptr at +16
cfmap = {}
for off in range(0, len(d)-32, 8):
    ptr = struct.unpack_from('<Q', d, off+16)[0]
    ln = struct.unpack_from('<Q', d, off+24)[0]
    if BASE <= ptr < BASE+len(d) and 0 < ln < 4000:
        # sanity: string at ptr is printable
        s = d[ptr-BASE:ptr-BASE+min(ln, 40)]
        if all(32 <= b < 127 or b in (9, 10) for b in s):
            cfmap.setdefault(ptr, []).append(BASE+off)

def adrp_target(ip, w):
    if (w & 0x9F000000) != 0x90000000:
        return None
    immlo = (w >> 29) & 0x3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    return (ip & ~0xFFF) + (imm << 12)

want = {}
for cva in [0x1003b8b8f, 0x1003b724b, 0x1003b718f, 0x1003be0bf, 0x1003becf1]:
    for c in cfmap.get(cva, []):
        want[c] = hex(cva)

print("\n== cfstring objects ==")
for cva, cs in sorted(want.items()):
    print(f"  {hex(cva)}")

hits = []
for off in range(0, len(d)-8, 4):
    w = struct.unpack_from('<I', d, off)[0]
    tgt = adrp_target(BASE+off, w)
    if tgt is None:
        continue
    for k in range(1, 7):
        off2 = off+4*k
        if off2+4 > len(d):
            break
        w2 = struct.unpack_from('<I', d, off2)[0]
        if (w2 & 0xFFC00000) == 0x91000000:
            ea = tgt + ((w2 >> 10) & 0xFFF)
            if ea in want:
                hits.append((BASE+off, want[ea]))

print("\n== xrefs (adrp+add -> cfstring) ==")
for ip, t in sorted(set(hits)):
    print(f"  {hex(ip)}  -> {t}")
