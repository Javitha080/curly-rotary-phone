import struct, pathlib
ld = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd').read_bytes()

# parse sections to identify where cell 0x1000bda68 lives and where 0x1000cf2c0 lives
ncmds = struct.unpack_from('<I', ld, 16)[0]
off = 32
sects = []
segs = []
for i in range(ncmds):
    cmd, cmdsize = struct.unpack_from('<II', ld, off)
    if cmd == 0x19:  # LC_SEGMENT_64
        segname = ld[off+8:off+24].split(b'\0')[0].decode()
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from('<QQQQ', ld, off+24)
        segs.append((segname, vmaddr, vmsize, fileoff, filesize))
        nsects = struct.unpack_from('<I', ld, off+64)[0]
        so = off + 72
        for _ in range(nsects):
            sectname = ld[so:so+16].split(b'\0')[0].decode()
            segn = ld[so+16:so+32].split(b'\0')[0].decode()
            addr, size = struct.unpack_from('<QQ', ld, so+32)
            fileoff = struct.unpack_from('<I', ld, so+48)[0]
            sects.append((segn, sectname, addr, size, fileoff))
            so += 80
    off += cmdsize

print('=== segments ===')
for s in segs:
    print('  %-16s vm=0x%x+0x%x fo=0x%x+0x%x' % s)

def sect_of(va):
    for segn, sectname, addr, size, fileoff in sects:
        if addr <= va < addr + size:
            return '%s,%s' % (segn, sectname)
    return '?'

for va in (0x1000bda60, 0x1000bda68, 0x1000bdac8, 0x1000cf2a0, 0x1000cf2c0, 0x1000cf440, 0x1000a3a68, 0x1000cf080):
    print('  va 0x%x -> %s' % (va, sect_of(va)))

def cstr_at(va, maxlen=100):
    fo = va - 0x100000000
    if 0 <= fo < len(ld):
        try:
            end = ld.index(b'\x00', fo)
            return ld[fo:end][:maxlen].decode('utf-8', 'replace')
        except Exception:
            return None
    return None

print('\n=== raw qwords at cell region 0x1000bda40..0x1000bdae0 ===')
fo0 = 0xbda40
for i in range(0, 0xa0, 8):
    q = struct.unpack_from('<Q', ld, fo0+i)[0]
    print('  0x%x: 0x%016x' % (0x1000bda40+i, q))

print('\n=== interpret cell values as (q & 0xFFFFFFFFF) + 0x100000000, +0x100000000 with high8 ===')
for cell_va in (0x1000bda60, 0x1000bda68, 0x1000bdac8, 0x1000bda90, 0x1000bda98, 0x1000bdaa0, 0x1000bdab0, 0x1000bdaf0, 0x1000bdaf8, 0x1000bdb10, 0x1000bdae8, 0x1000bd3e0, 0x1000bd2d0, 0x1000bd398, 0x1000bd3a0, 0x1000bd9d8, 0x1000bde88, 0x1000bde90, 0x1000bde98, 0x1000bdca0, 0x1000bdcb0, 0x1000bda00):
    fo = cell_va - 0x100000000
    q = struct.unpack_from('<Q', ld, fo)[0]
    # hypothesis A: dyld arm64e rebase: target=low36, high8=bits36-43
    low36 = q & 0xFFFFFFFFF
    high8 = (q >> 36) & 0xFF
    vmA = (high8 << 36) | low36
    # hypothesis B: strip bit51 (next marker), add 0x100000000
    plain = q & 0xFFFFFFFFFFF
    vmB = plain + 0x100000000 if plain < 0x40000000 else plain
    sA = cstr_at(vmA, 60)
    sB = cstr_at(vmB, 60)
    # hypothesis C: pointer is actually a CFString entry at 0x100000000+plain
    print('  cell 0x%x: q=0x%x' % (cell_va, q))
    print('     A vm=0x%x -> %r' % (vmA, sA))
    print('     B vm=0x%x -> %r' % (vmB, sB))

print('\n=== dump 32B at 0x1000cf2c0 and 0x1000cf440 as potential cfstring structs ===')
for va in (0x1000cf2a0, 0x1000cf2c0, 0x1000cf440, 0x1000cf080):
    fo = va - 0x100000000
    if fo + 32 <= len(ld):
        a, b, c, d = struct.unpack_from('<QQQQ', ld, fo)
        # cfstring: {isa, flags/info, ptr, length} or {ptr at +16}
        sp = None
        if 0x100000000 <= c < 0x100100000:
            sp = cstr_at(c, 70)
        print('  0x%x: %016x %016x %016x %016x  ptr16->%r' % (va, a, b, c, d, sp))
