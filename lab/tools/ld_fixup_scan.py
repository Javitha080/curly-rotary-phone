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
for seg, sect, addr, size, fileoff in secs:
    if seg == '__TEXT' and sect == '__text':
        taddr, toff, tsize = addr, fileoff, size
region = ld[toff:toff+tsize]

def sect_of_va(va):
    for seg, sect, addr, size, fileoff in secs:
        if addr <= va < addr + size:
            return '%s/%s' % (seg, sect)
    return '?'

def cstr_at(va, maxlen=90):
    fo = va - 0x100000000
    if 0 <= fo < len(ld):
        try:
            end = ld.index(b'\x00', fo)
            return ld[fo:end][:maxlen].decode('utf-8', 'replace')
        except Exception:
            return None
    return None

# strings of interest: fileoff = va & 0xFFFFFFFF (since va = 0x100000000 + fileoff)
targets = {
    0xa39ea: 'ShouldHactivate',
    0xa3a68: 'This is some kinda dev board: %s',
    0xa3a89: 'we are overriding hactivation',
    0xa3aa7: 'no hactivation override detected',
    0xa3ac8: 'product_type: %@',
    0xa3ada: 'has_telephony: %s, should_hactivate: %s',
    0xa3b02: 'baseband_class: %d',
    0xa39c0: 'Overriding machine type with',
    0xa3953: 'MachineHack',
    0xa4ea3: 'MachineHack2',
    0xa39fa: 'IODeviceTree:/baseband',
    0xa3a17: 'IODeviceTree:/product',
    0xa3a3f: 'hw.model',
}

print('=== qwords whose low32 == target fileoff (fixup-encoded pointer scan) ===')
# scan whole file at 8-byte alignment AND unaligned (structs may be at +16)
hits = {}
for i in range(0, len(ld) - 8):
    low = struct.unpack_from('<I', ld, i)[0]
    if low in targets:
        q = struct.unpack_from('<Q', ld, i)[0]
        # skip if inside the cstring itself (string bytes)
        if 0x97270 <= i < 0xa60cf:
            continue
        # skip if it's just the string data or code immediate: require q != plain va and looks pointer-ish
        va = 0x100000000 + i
        sect = sect_of_va(va) if False else None
        hits.setdefault(targets[low], []).append((i, q))

for name in sorted(hits):
    print('\n  %s:' % name)
    for i, q in hits[name][:12]:
        va_guess = 0x100000000 + i
        # identify section by scanning secs (fileoff-based)
        sec = '?'
        for seg, sect, addr, size, fileoff in secs:
            if fileoff <= i < fileoff + size:
                sec = '%s/%s' % (seg, sect)
                break
        print('    fileoff=0x%x q=0x%x in %s' % (i, q, sec))
    if len(hits[name]) > 12:
        print('    ... +%d more' % (len(hits[name]) - 12))

# for each slot found in data sections, find adrp+add code refs
print('\n\n=== code refs to slots (adrp+add window 16) ===')
slot_vas = {}
for name, lst in hits.items():
    for i, q in lst:
        for seg, sect, addr, size, fileoff in secs:
            if fileoff <= i < fileoff + size and seg != '__TEXT':
                slot_va = addr + (i - fileoff)
                slot_vas.setdefault(name, set()).add(slot_va)

for name in sorted(slot_vas):
    for slot_va in sorted(slot_vas[name]):
        page = slot_va & ~0xFFF
        imm12 = slot_va & 0xFFF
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
        print('  %-40s slot=0x%x refs=%s' % (name, slot_va, sorted(hex(p) for p in found) or 'NONE'))
