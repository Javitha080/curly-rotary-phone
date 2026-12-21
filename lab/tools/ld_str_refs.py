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

needles = [
    b'ShouldHactivate',
    b'This is some kinda dev board: %s',
    b'we are overriding hactivation',
    b'no hactivation override detected',
    b'product_type: %@',
    b'has_telephony: %s, should_hactivate: %s',
    b'baseband_class: %d',
]

# content search -> exact VA
print('=== content search ===')
str_va = {}
for nd in needles:
    fo = ld.find(nd)
    if fo < 0:
        print('  NOT FOUND: %r' % nd)
        continue
    va = 0x100000000 + fo
    str_va[nd] = va
    print('  %-45s fileoff=0x%x va=0x%x' % (nd.decode(), fo, va))

# ref scan: adrp+add window 16, ADR, ldr-literal
print('\n=== refs ===')
for nd, va in str_va.items():
    page = va & ~0xFFF
    imm12 = va & 0xFFF
    found = set()
    # adrp+add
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
                        found.add(pc)
                        break
                    if (w2 & 0xFF000000) in (0x94000000, 0x14000000):  # bl/b clobber flow? keep scanning
                        pass
        # ADR
        if (w & 0x9F000000) == 0x10000000:
            immlo = (w >> 29) & 3; immhi = (w >> 5) & 0x7FFFF
            imm = sx((immhi << 2) | immlo, 21)
            pc = taddr + i
            if pc + imm == va:
                found.add(pc)
    # ldr-literal -> pool ptr
    for i in range(0, len(region)-4, 4):
        w = struct.unpack_from('<I', region, i)[0]
        if (w & 0xFF000000) == 0x58000000:
            imm19 = (w >> 5) & 0x7FFFF
            imm = sx(imm19, 19) << 2
            pc = taddr + i
            pool = pc + imm
            fo = pool - 0x100000000
            if 0 <= fo + 8 <= len(ld):
                ptr = struct.unpack_from('<Q', ld, fo)[0]
                if ptr == va:
                    found.add(pc)
    print('  %-45s refs=%s' % (nd.decode(), sorted(hex(p) for p in found) or 'NONE'))

# deref pointer cells on 0x1000bd000 page seen in context
print('\n=== deref pointer cells (page 0x1000bd000) ===')
for cell in (0xa60, 0xa68, 0xac8, 0xab0, 0xae8, 0xa90, 0xa98, 0xaa0, 0xaf0, 0xaf8, 0xb10):
    fo = 0xbd000 + cell - 0x100000000 + 0x100000000 - 0x100000000
    fo = (0x1000bd000 + cell) - 0x100000000
    if fo + 8 <= len(ld):
        ptr = struct.unpack_from('<Q', ld, fo)[0]
        s = None
        pfo = ptr - 0x100000000
        if 0 <= pfo < len(ld):
            end = ld.find(b'\x00', pfo)
            if 0 < end - pfo < 120:
                try:
                    s = ld[pfo:end].decode('utf-8')
                except Exception:
                    s = None
        print('  cell 0x%x -> 0x%x %r' % (0x1000bd000 + cell, ptr, s))

# decode override-logger function 0x10002dc0c
print('\n=== function @0x10002dc0c ===')
start = 0x10002dc0c
buf = region[start - taddr: start - taddr + 0x500]
lines = []
for ins in md.disasm(buf, start):
    lines.append((ins.address, ins.mnemonic, ins.op_str))
    if ins.mnemonic == 'ret' and len(lines) > 20:
        break
    if len(lines) >= 220:
        break
def cstr_at(va_):
    fo = va_ - 0x100000000
    if 0 <= fo < len(ld):
        end = ld.find(b'\x00', fo)
        if 0 < end - fo < 150:
            try:
                return ld[fo:end].decode('utf-8')
            except Exception:
                return None
    return None
for idx, (addr, m, o) in enumerate(lines):
    line = '  0x%x: %s %s' % (addr, m, o)
    if m in ('add', 'adrp') and '#' in o:
        try:
            v = int(o.split('#')[1], 16)
            if 0x100000000 <= v < 0x100100000:
                s = cstr_at(v)
                if s: line += '   ; %r' % s
        except Exception:
            pass
    if m == 'bl':
        try:
            line += '   ; -> %s' % hex(int(o.split('#')[1], 16))
        except Exception:
            pass
    print(line)
    if m == 'ret':
        break

# callers of 0x10002dc0c
print('\n=== callers of 0x10002dc0c ===')
for i in range(0, len(region)-4, 4):
    w = struct.unpack_from('<I', region, i)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm26 = w & 0x3FFFFFF
        pc = taddr + i
        if pc + sx(imm26, 26) * 4 == 0x10002dc0c:
            print('  bl at 0x%x' % pc)
