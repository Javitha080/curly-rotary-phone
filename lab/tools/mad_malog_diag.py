"""Diagnostic: how is page 0x10033b000 (maLog/property-log page) referenced in mad?

Dump every ADRP to that page + following 8 instructions, and verify bytes
at 0x10033b730 / 0x10033b21c look like function prologues.
"""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

MAD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
PAGE = 0x10033b000
TARGETS = {0x10033b730, 0x10033b21c}

with open(MAD, 'rb') as f:
    data = f.read()

tva, tsz, tfo = 0x100001780, 0x34ca7c, 0x1780
blob = data[tfo:tfo+tsz]

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

# 1) verify prologues
for va in TARGETS:
    fo = va - 0x100000000
    w = struct.unpack_from('<I', data, fo)[0]
    print(f'{hex(va)}: first word = {hex(w)}')
    for insn in md.disasm(data[fo:fo+16], va):
        print(f'    {hex(insn.address)}: {insn.mnemonic} {insn.op_str}')

# 2) all ADRP to PAGE
print('\n=== ADRP to page %s ===' % hex(PAGE))
count = 0
for i in range(0, len(blob)-3, 4):
    w = struct.unpack_from('<I', blob, i)[0]
    if (w >> 24) & 0x1F != 0x10:
        continue
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    pc = tva + i
    page = (pc & ~0xFFF) + (imm << 12)
    if page != PAGE:
        continue
    count += 1
    print(f'\n-- adrp @ {hex(pc)} --')
    for insn in md.disasm(blob[i:i+36], pc):
        print(f'    {hex(insn.address)}: {insn.mnemonic} {insn.op_str}')
print(f'\ntotal adrp to page: {count}')

# 3) also: any add with imm12 == 0x730 or 0x21c anywhere
print('\n=== ADD #0x730 / #0x21c in __text ===')
n = 0
for i in range(0, len(blob)-3, 4):
    w = struct.unpack_from('<I', blob, i)[0]
    if (w & 0xFFC00000) == 0x91000000:
        imm12 = (w >> 10) & 0xFFF
        if (w >> 22) & 1:
            imm12 <<= 12
        if imm12 in (0x730, 0x21c):
            pc = tva + i
            n += 1
            if n <= 40:
                for insn in md.disasm(blob[i-8:i+12], pc-8):
                    mark = ' <== ' if insn.address == pc else '     '
                    print(f'{mark}{hex(insn.address)}: {insn.mnemonic} {insn.op_str}')
                print()
print(f'total: {n}')
