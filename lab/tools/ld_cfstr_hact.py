import struct, pathlib
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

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

ld = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd').read_bytes()
secs = sections(ld)
taddr = toff = tsize = None
cfstr = None
for seg, sect, addr, size, fileoff in secs:
    if seg == '__TEXT' and sect == '__text':
        taddr, toff, tsize = addr, fileoff, size
    if seg == '__DATA_CONST' and sect == '__cfstring':
        cfstr = (addr, size, fileoff)
region = ld[toff:toff+tsize]

def cstr_at(va, maxlen=140):
    fo = va - 0x100000000
    if 0 <= fo < len(ld):
        try:
            end = ld.index(b'\x00', fo)
            return ld[fo:end][:maxlen].decode('utf-8', 'replace')
        except Exception:
            return None
    return None

# 1) scan __cfstring for entries whose data ptr matches our strings
want = {
    0x1000a39ea: 'ShouldHactivate',
    0x1000a3a68: 'This is some kinda dev board: %s',
    0x1000a3a89: 'we are overriding hactivation',
    0x1000a3aa7: 'no hactivation override detected',
    0x1000a3ac8: 'product_type: %@',
    0x1000a3ada: 'has_telephony: %s, should_hactivate: %s',
    0x1000a3b02: 'baseband_class: %d',
    0x1000a39c0: 'Overriding machine type with',
    0x1000a3953: 'MachineHack@3953',
    0x1000a4ea3: 'MachineHack@4ea3',
}
print('=== cfstring entries with data == wanted ===')
cf_hits = {}
addr, size, fileoff = cfstr
for i in range(0, size - 32, 32):
    entry_va = addr + i
    data_ptr = struct.unpack_from('<Q', ld, fileoff + i + 16)[0]
    if data_ptr in want:
        length = struct.unpack_from('<Q', ld, fileoff + i + 24)[0]
        cf_hits[entry_va] = want[data_ptr]
        print('  cfstring @0x%x -> data=0x%x len=%d (%s)' % (entry_va, data_ptr, length, want[data_ptr]))

# 2) find pointer cells (in __DATA_CONST/__const and __DATA) encoding these cfstring VAs
#    encoding observed: 0x8000000000000 | (cfva - 0x100000000)
print('\n=== pointer cells encoding those cfstrings ===')
cell_of_cf = {}
for cfva in cf_hits:
    enc = 0x8000000000000 | (cfva - 0x100000000)
    pat = struct.pack('<Q', enc)
    start = 0
    while True:
        j = ld.find(pat, start)
        if j < 0: break
        # align check: should be in __DATA_CONST
        cell_va = 0x100000000 + j
        cell_of_cf.setdefault(cfva, []).append(cell_va)
        print('  cfstring 0x%x (%s) <- cell @0x%x (fileoff 0x%x)' % (cfva, cf_hits[cfva], cell_va, j))
        start = j + 1

# 3) find adrp+add refs to those cells
print('\n=== code refs to cells (adrp+add window 16) ===')
for cfva, cells in cell_of_cf.items():
    for cell_va in cells:
        page = cell_va & ~0xFFF
        imm12 = cell_va & 0xFFF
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
        print('  %-35s cell 0x%x refs=%s' % (cf_hits[cfva], cell_va, sorted(hex(p) for p in found) or 'NONE'))

# 4) also scan ALL cfstrings for data in hactivation cstring cluster 0x1000a3900-0x1000a3b80
print('\n=== all cfstrings pointing into 0x1000a3900-0x1000a3b80 ===')
for i in range(0, size - 32, 32):
    entry_va = addr + i
    data_ptr = struct.unpack_from('<Q', ld, fileoff + i + 16)[0]
    if 0x1000a3900 <= data_ptr < 0x1000a3b80:
        s = cstr_at(data_ptr, 70)
        print('  cfstring @0x%x -> 0x%x %r' % (entry_va, data_ptr, s))
