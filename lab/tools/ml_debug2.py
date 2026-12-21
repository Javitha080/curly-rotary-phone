"""Print ALL mad sections; brute-force MALog method-list relative bases
against __objc_methname to identify name field semantics."""
import struct, pathlib

data = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd').read_bytes()

def rv(va, n):
    fo = va - 0x100000000
    if fo < 0 or fo + n > len(data):
        return b''
    return data[fo:fo+n]

ncmds = struct.unpack_from('<I', data, 16)[0]
off = 32
secs = []
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from('<II', data, off)
    if cmd == 0x19:
        nsects = struct.unpack_from('<I', data, off+64)[0]
        so = off + 72
        for _s in range(nsects):
            sname = data[so:so+16].split(b'\x00')[0].decode()
            sseg = data[so+16:so+32].split(b'\x00')[0].decode()
            addr, size = struct.unpack_from('<QQ', data, so+32)
            secs.append((sseg, sname, addr, size))
            so += 80
    off += cmdsz
for sseg, sname, addr, size in secs:
    print(f'  {sseg}.{sname}: {hex(addr)} +{hex(size)}')

methname = [s for s in secs if s[1] == '__objc_methname']
print('\nmethname:', [(hex(a), hex(z)) for _, _, a, z in methname])

def cstr(va, n=120):
    b = rv(va, n)
    z = b.find(b'\x00')
    if z < 0:
        return None
    s = b[:z].decode('utf-8', 'replace')
    return s if all(32 <= ord(c) < 127 for c in s) else None

if methname:
    mn_a, mn_z = methname[0][2], methname[0][2] + methname[0][3]
    print(f'methname range {hex(mn_a)}..{hex(mn_z)}')
    methods = 0x100352bd8
    hdr = rv(methods, 8)
    entsize_flags, count = struct.unpack('<II', hdr)
    for i in range(count):
        eoff = methods + 8 + i * 12
        a, b, c = struct.unpack('<iii', rv(eoff, 12))
        hits = []
        for fl, r in (('name', a), ('types', b), ('imp', c)):
            for bl in (eoff, eoff + 4, eoff + 8, methods, methods + 8, 0x100000000):
                t = bl + r
                if mn_a <= t < mn_z:
                    hits.append((fl, hex(bl), hex(t), cstr(t)))
        print(f'  [{i}] {hits}')
