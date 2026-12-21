import struct, pathlib
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

ld = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd').read_bytes()

def sections(data):
    ncmds = struct.unpack_from('<I', data, 16)[0]
    off = 32; out = []
    for i in range(ncmds):
        cmd, cmdsize = struct.unpack_from('<II', data, off)
        if cmd == 0x19:
            nsects = struct.unpack_from('<I', data, off + 64)[0]
            so = off + 72
            for _ in range(nsects):
                sectname = data[so:so+16].split(b'\0')[0].decode()
                segname = data[so+16:so+32].split(b'\0')[0].decode()
                addr, size = struct.unpack_from('<QQ', data, so + 32)
                fileoff = struct.unpack_from('<I', data, so + 48)[0]
                out.append((segname, sectname, addr, size, fileoff))
                so += 80
        off += cmdsize
    return out

def sx(v, b): return v - (1<<b) if v & (1<<(b-1)) else v
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
secs = sections(ld)
taddr = toff = tsize = None
cfaddr = cfoff = cfsize = None
const_addr = const_off = const_size = None
for seg, sect, addr, size, fileoff in secs:
    if seg == '__TEXT' and sect == '__text':
        taddr, toff, tsize = addr, fileoff, size
    if sect == '__cfstring':
        cfaddr, cfoff, cfsize = addr, fileoff, size
    if seg == '__DATA_CONST' and sect == '__const':
        const_addr, const_off, const_size = addr, fileoff, size
region = ld[toff:toff+tsize]
print('__text va=0x%x fo=0x%x size=0x%x' % (taddr, toff, tsize))
print('__cfstring va=0x%x fo=0x%x size=0x%x' % (cfaddr, cfoff, cfsize))
print('__const va=0x%x fo=0x%x size=0x%x' % (const_addr, const_off, const_size))

targets = {
    0xa39ea: ('ShouldHactivate', 15),
    0xa3a68: ('This is some kinda dev board: %s', 31),
    0xa3a89: ('we are overriding hactivation', 29),
    0xa3aa7: ('no hactivation override detected', 32),
    0xa3ac8: ('product_type: %@', 16),
    0xa3ada: ('has_telephony: %s, should_hactivate: %s', 39),
    0xa3b02: ('baseband_class: %d', 18),
    0xa39c0: ('Overriding machine type with', 28),
    0xa3953: ('MachineHack', 11),
    0xa4ea3: ('MachineHack2', 11),
}

# 1) find cfstring entries whose data field low32 == target fileoff
print('\n=== cfstring entries for target strings ===')
cf_hits = {}  # target_fo -> [(cfstring_va, len_field)]
for i in range(0, cfsize - 32, 32):
    entry_va = cfaddr + i
    ptr = struct.unpack_from('<Q', ld, cfoff + i + 16)[0]
    ln = struct.unpack_from('<Q', ld, cfoff + i + 24)[0]
    pfo = ptr & 0xFFFFFFFF
    if pfo in targets:
        name, expect_len = targets[pfo]
        cf_hits.setdefault(pfo, []).append((entry_va, ln, ptr))
        print('  cfstring 0x%x -> fileoff 0x%x len=%d (expect %d) %s raw=0x%x' % (
            entry_va, pfo, ln, expect_len, name, ptr))

# 2) find __const cells pointing at those cfstring entries (mask low32)
print('\n=== __const cells pointing at those cfstring entries ===')
cell_hits = {}  # cfstring_va -> [cell_va]
for fo_off in range(0, const_size - 8, 8):
    cell_va = const_addr + fo_off
    val = struct.unpack_from('<Q', ld, const_off + fo_off)[0]
    vlow = val & 0xFFFFFFFF
    for pfo, entries in cf_hits.items():
        for entry_va, ln, _ in entries:
            if vlow == (entry_va & 0xFFFFFFFF):
                cell_hits.setdefault(entry_va, []).append(cell_va)
for entry_va, cells in sorted(cell_hits.items()):
    print('  cfstring 0x%x <- cells: %s' % (entry_va, [hex(c) for c in cells]))

# 3) find adrp+add refs in __text to those cells (window 16)
print('\n=== adrp+add refs to cells ===')
refs = {}
for i in range(0, len(region)-4, 4):
    w = struct.unpack_from('<I', region, i)[0]
    if (w & 0x9F000000) == 0x90000000:
        immlo = (w >> 29) & 3; immhi = (w >> 5) & 0x7FFFF
        imm = sx((immhi << 2) | immlo, 21) << 12
        pc = taddr + i
        page = (pc & ~0xFFF) + imm
        for k in range(1, 17):
            if i + 4*k + 4 > len(region): break
            w2 = struct.unpack_from('<I', region, i + 4*k)[0]
            if (w2 & 0xFF800000) == 0x91000000:
                tgt = page + ((w2 >> 10) & 0xFFF)
                for entry_va, cells in cell_hits.items():
                    if tgt in cells:
                        refs.setdefault(entry_va, []).append((pc, tgt))
for entry_va, rs in sorted(refs.items()):
    # identify string
    name = '?'
    for pfo, entries in cf_hits.items():
        for e_va, ln, _ in entries:
            if e_va == entry_va:
                name = targets[pfo][0]
    print('  %-40s refs: %s' % (name, ['0x%x->cell0x%x' % (a, b) for a, b in rs]))

# 4) also: direct adrp+add to cfstring entries themselves (some code uses CFString directly)
print('\n=== direct adrp+add refs to cfstring entries ===')
for pfo, entries in cf_hits.items():
    for entry_va, ln, _ in entries:
        page = entry_va & ~0xFFF
        imm12 = entry_va & 0xFFF
        found = []
        for i in range(0, len(region)-4, 4):
            w = struct.unpack_from('<I', region, i)[0]
            if (w & 0x9F000000) == 0x90000000:
                immlo = (w >> 29) & 3; immhi = (w >> 5) & 0x7FFFF
                imm = sx((immhi << 2) | immlo, 21) << 12
                pc = taddr + i
                if ((pc & ~0xFFF) + imm) == page:
                    for k in range(1, 17):
                        if i + 4*k + 4 > len(region): break
                        w2 = struct.unpack_from('<I', region, i + 4*k)[0]
                        if (w2 & 0xFF800000) == 0x91000000 and ((w2 >> 10) & 0xFFF) == imm12:
                            found.append(pc)
                            break
        if found:
            print('  %-40s cfstring 0x%x refs: %s' % (targets[pfo][0], entry_va, [hex(f) for f in found]))
