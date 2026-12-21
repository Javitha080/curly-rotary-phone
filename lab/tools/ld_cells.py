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

secs = sections(ld)
print('=== segments/sections containing key VAs ===')
for seg, sect, addr, size, fileoff in secs:
    # mark regions of interest
    marks = []
    for va in (0x1000bd000, 0x1000cf2a0, 0x1000a39ea, 0x1000a5a89, 0x10002dcb8, 0x100011d10):
        if addr <= va < addr + size:
            marks.append(hex(va))
    if marks:
        print('  %s/%s va=0x%x size=0x%x fileoff=0x%x  %s' % (seg, sect, addr, size, fileoff, marks))

print('\n=== raw hex at fileoff 0xbda60..0xbdb40 ===')
fo = 0xbda60
for row in range(0, 0xe0, 16):
    chunk = ld[fo+row:fo+row+16]
    print('  0x%x: %s' % (fo+row, ' '.join('%02x' % b for b in chunk)))

# decode adrp at 0x10002dcb8 and 0x100011d0c manually
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
print('\n=== manual adrp decode ===')
for va in (0x10002dcb8, 0x10002dcb0, 0x100011d0c, 0x100011d00):
    f = va - 0x100000000
    w = struct.unpack_from('<I', ld, f)[0]
    if (w & 0x9F000000) == 0x90000000:
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= (1 << 21)
        imm <<= 12
        tgt = (va & ~0xFFF) + imm
        print('  0x%x: word=0x%08x adrp target = 0x%x' % (va, w, tgt))
    else:
        print('  0x%x: word=0x%08x NOT adrp' % (va, w))

# resolve CFString-like structs pointed by table cells
print('\n=== resolve table cells through 0x80000000xxxxxxxx ===')
def cstr_at(va, maxlen=100):
    f = va - 0x100000000
    if 0 <= f < len(ld):
        try:
            end = ld.index(b'\x00', f)
            return ld[f:end][:maxlen].decode('utf-8', 'replace')
        except Exception:
            return None
    return None

cells = (0xa60, 0xa68, 0xac8, 0xab0, 0xae8, 0xa90, 0xa98, 0xaa0, 0xaf0, 0xaf8, 0xb10, 0x9d8, 0x3e0, 0x2d0, 0x398, 0x3a0, 0xca0, 0xcb0, 0xa00, 0xdf8)
for off in cells:
    cva = 0x1000bd000 + off
    cfo = cva - 0x100000000
    if cfo + 8 > len(ld):
        continue
    raw = struct.unpack_from('<Q', ld, cfo)[0]
    # try interpretations
    for cand in (raw, raw & 0xFFFFFFFFFFFF, raw & 0x7FFFFFFFFF, raw - 0x8000000000000):
        if 0x100000000 <= cand < 0x100100000:
            pfo = cand - 0x100000000
            if pfo + 32 <= len(ld):
                q0, q1, q2, q3 = struct.unpack_from('<QQQQ', ld, pfo)
                s = cstr_at(q2)
                if s and all(32 <= ord(c) < 127 for c in s[:40]):
                    print('  cell 0x%x raw=0x%x -> struct@0x%x: isa=0x%x info=0x%x data=0x%x len=%d -> %r' % (
                        cva, raw, cand, q0, q1, q2, q3, s))
                    break
    else:
        print('  cell 0x%x raw=0x%x (unresolved)' % (cva, raw))
