import struct, pathlib, datetime, json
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
    if sect == '__cfstring':
        cfstr = (addr, size, fileoff)
region = ld[toff:toff+tsize]

def cstr_at(va):
    # __TEXT: fileoff = va - 0x100000000
    fo = va - 0x100000000
    if 0 <= fo < len(ld):
        end = ld.index(b'\x00', fo)
        return ld[fo:end]
    return None

# 1) resolve IODeviceTree keys
for va in (0x1000cdc00, 0x1000cdc20, 0x1000cdbe0):
    print('key 0x%x = %r' % (va, cstr_at(va)))

# 2) string offsets of interest on page 0x1000a3000
base = 0x1000a3000
interest = {
    0x9ea: 'ShouldHactivate',
    0x9fa: 'IODeviceTree:/baseband',
    0xa17: 'IODeviceTree:/product',
    0xa3f: 'hw.model',
    0xa68: 'This is some kinda dev board: %s',
    0xa89: 'we are overriding hactivation',
    0xaa7: 'no hactivation override detected',
    0xac8: 'product_type: %@',
    0xada: 'has_telephony: %s, should_hactivate: %s',
    0xb02: 'baseband_class: %d',
}

# 3) cfstring entries pointing at these VAs
print('\n=== cfstring entries pointing at hactivation strings ===')
cf_entries = {}
if cfstr:
    addr, size, fileoff = cfstr
    for i in range(0, size - 32, 32):
        entry_va = addr + i
        sptr = struct.unpack_from('<Q', ld, fileoff + i + 16)[0]
        slen = struct.unpack_from('<Q', ld, fileoff + i + 24)[0]
        if 0x1000a3000 <= sptr < 0x1000a4000:
            off = sptr - base
            name = interest.get(off, '?')
            cf_entries[entry_va] = (sptr, slen, name)
            print('  cfstring @0x%x -> 0x%x len=%d (%s)' % (entry_va, sptr, slen, name))

# 4) refs to those cfstring entries (adrp+add on their page) + direct ADD-imm scan
print('\n=== direct ADD-imm scan for string offsets (window 15) ===')
hits = {}
for i in range(0, len(region)-4, 4):
    w = struct.unpack_from('<I', region, i)[0]
    if (w & 0x9F000000) == 0x90000000:
        immlo = (w >> 29) & 3; immhi = (w >> 5) & 0x7FFFF
        imm = sx((immhi << 2) | immlo, 21) << 12
        pc = taddr + i
        if ((pc & ~0xFFF) + imm) == 0x1000a3000:
            for k in range(1, 15):
                if i + 4*k + 4 > len(region): break
                w2 = struct.unpack_from('<I', region, i + 4*k)[0]
                if (w2 & 0xFF800000) == 0x91000000:
                    off = (w2 >> 10) & 0xFFF
                    if off in interest:
                        hits.setdefault(off, []).append(pc)
for off, name in sorted(interest.items()):
    print('  0x%-5x %-40s refs=%s' % (off, name, [hex(p) for p in hits.get(off, [])] or 'NONE'))

print('\n=== refs to cfstring entries ===')
for entry_va in cf_entries:
    page = entry_va & ~0xFFF
    imm12 = entry_va & 0xFFF
    for i in range(0, len(region)-4, 4):
        w = struct.unpack_from('<I', region, i)[0]
        if (w & 0x9F000000) == 0x90000000:
            immlo = (w >> 29) & 3; immhi = (w >> 5) & 0x7FFFF
            imm = sx((immhi << 2) | immlo, 21) << 12
            pc = taddr + i
            if ((pc & ~0xFFF) + imm) == page:
                for k in range(1, 10):
                    if i + 4*k + 4 > len(region): break
                    w2 = struct.unpack_from('<I', region, i + 4*k)[0]
                    if (w2 & 0xFF800000) == 0x91000000 and ((w2 >> 10) & 0xFFF) == imm12:
                        print('  0x%x -> cfstring 0x%x (%s)' % (pc, entry_va, cf_entries[entry_va][2]))
                        break
