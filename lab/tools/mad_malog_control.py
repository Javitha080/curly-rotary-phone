"""Control test for mad ADRP scanner + broad target-range scans.

1. ADRP to page 0x1003f9000 (known ~40 hits for format struct 0x1003f9708)
   -> validates scanner correctness.
2. All BL targets in [0x10033b000, 0x10033c000)
3. All ADR targets in same range
4. All B targets in same range
5. Identify what function 0x10033b730 is inside (find enclosing function start
   by scanning backwards for pacibsp/stp prologue pattern) and its size.
"""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

MAD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'

with open(MAD, 'rb') as f:
    data = f.read()

tva, tsz, tfo = 0x100001780, 0x34ca7c, 0x1780
blob = data[tfo:tfo+tsz]

def adrp_targets():
    out = []
    for i in range(0, len(blob)-3, 4):
        w = struct.unpack_from('<I', blob, i)[0]
        if (w >> 24) & 0x1F != 0x10:
            continue
        if (w & 0x80000000) == 0:  # ADR not ADRP
            continue
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= (1 << 21)
        pc = tva + i
        page = (pc & ~0xFFF) + (imm << 12)
        out.append((pc, page, w & 0x1F))
    return out

adps = adrp_targets()
n9000 = [x for x in adps if x[1] == 0x1003f9000]
print(f'ADRP to 0x1003f9000 (control, expect ~40): {len(n9000)}')
n33b = [x for x in adps if x[1] == 0x10033b000]
print(f'ADRP to 0x10033b000: {len(n33b)}')

# BL / B / ADR into range
lo, hi = 0x10033b000, 0x10033c000
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
bl_hits, b_hits, adr_hits = [], [], []
for i in range(0, len(blob)-3, 4):
    w = struct.unpack_from('<I', blob, i)[0]
    pc = tva + i
    if (w & 0xFC000000) == 0x94000000:  # BL
        imm = w & 0x03FFFFFF
        if imm & 0x02000000:
            imm -= 0x04000000
        t = pc + (imm << 2)
        if lo <= t < hi:
            bl_hits.append((pc, t))
    elif (w & 0xFC000000) == 0x14000000:  # B
        imm = w & 0x03FFFFFF
        if imm & 0x02000000:
            imm -= 0x04000000
        t = pc + (imm << 2)
        if lo <= t < hi:
            b_hits.append((pc, t))
    elif (w & 0x9F000000) == 0x10000000:  # ADR
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= (1 << 21)
        t = pc + imm
        if lo <= t < hi:
            adr_hits.append((pc, t))

print(f'\nBL into [0x10033b000,0x10033c000): {len(bl_hits)}')
for pc, t in bl_hits[:30]:
    print(f'  bl @ {hex(pc)} -> {hex(t)}')
print(f'B into range: {len(b_hits)}')
for pc, t in b_hits[:30]:
    print(f'  b @ {hex(pc)} -> {hex(t)}')
print(f'ADR into range: {len(adr_hits)}')
for pc, t in adr_hits[:30]:
    print(f'  adr @ {hex(pc)} -> {hex(t)}')

# Enclosing function of 0x10033b730: scan backwards for pacibsp (0xd503237f) or
# typical prologue stp x29,x30 (0xa9bf7bfd)
print('\n=== enclosing function of 0x10033b730 ===')
off730 = 0x10033b730 - tva
found = None
for i in range(off730, max(0, off730 - 0x4000), -4):
    w = struct.unpack_from('<I', blob, i)[0]
    if w == 0xd503237f:  # pacibsp
        found = tva + i
        break
    if w == 0xa9bf7bfd:  # stp x29, x30, [sp, #-0x10]!
        found = tva + i
        break
print(f'  prologue at: {hex(found) if found else "NOT FOUND within 16KB"}')
if found:
    for insn in md.disasm(data[found - 0x100000000:][:48], found):
        print(f'    {hex(insn.address)}: {insn.mnemonic} {insn.op_str}')

# same for 0x10033b21c
print('\n=== enclosing function of 0x10033b21c ===')
off21c = 0x10033b21c - tva
w = struct.unpack_from('<I', blob, off21c)[0]
print(f'  word at target: {hex(w)} (pacibsp={w==0xd503237f})')

# What is between 0x10033b21c and 0x10033b730? distance
print(f'\n  distance 0x10033b730 - 0x10033b21c = {0x10033b730-0x10033b21c:#x} ({0x10033b730-0x10033b21c} bytes)')

# Find function END of property-log (retab/ret) after 0x10033b21c
print('\n=== scan for ret/retab after 0x10033b21c ===')
for i in range(off21c, off21c + 0x800, 4):
    w = struct.unpack_from('<I', blob, i)[0]
    if w in (0xd65f03c0, 0xd65f0fff):  # ret / retab
        print(f'  ret @ {hex(tva+i)} (offset +{i-off21c:#x})')
        break

# mad: how many total functions? and is there an objc method list referencing these?
print('\n=== objc method IMPs referencing 0x10033bxxx? (raw scan all sections) ===')
ncmds = struct.unpack_from('<I', data, 16)[0]
off = 32
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from('<II', data, off)
    if cmd == 0x19:
        segname = data[off+8:off+24].split(b'\x00')[0].decode()
        vmaddr, vmsz = struct.unpack_from('<QQ', data, off+24)
        fileoff = struct.unpack_from('<Q', data, off+40)[0]
        blob2 = data[fileoff:fileoff+vmsz]
        for tgt in (0x10033b21c, 0x10033b730):
            needle = struct.pack('<Q', tgt)
            p = blob2.find(needle)
            while p >= 0:
                print(f'  {hex(vmaddr+p)} ({segname}): {hex(tgt)}')
                p = blob2.find(needle, p+1)
    off += cmdsz
