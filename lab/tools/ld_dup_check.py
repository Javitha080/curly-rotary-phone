import struct, pathlib
ld = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd').read_bytes()

needles = [
    b'ShouldHactivate',
    b'This is some kinda dev board: %s',
    b'we are overriding hactivation',
    b'no hactivation override detected',
    b'product_type: %@',
    b'has_telephony: %s, should_hactivate: %s',
    b'baseband_class: %d',
    b'Overriding machine type with',
    b'MachineHack',
]

print('=== ALL occurrences ===')
for nd in needles:
    pos = []
    start = 0
    while True:
        i = ld.find(nd, start)
        if i < 0: break
        pos.append(hex(i))
        start = i + 1
    print('  %-45s %s' % (nd.decode(), pos))

print('\n=== bytes around referenced VAs (fileoff = va-0x100000000) ===')
for va in (0x1000a5a1f, 0x1000a5a79, 0x1000a5a89, 0x1000a59ea, 0x1000a5ada, 0x1000a3a79):
    fo = va - 0x100000000
    chunk = ld[fo:fo+80]
    end = chunk.find(b'\x00')
    print('  va 0x%x (fo 0x%x): %r' % (va, fo, chunk[:end if 0 < end < 80 else 80]))

# raw adrp bytes at 0x10002dcb0/0x10002dcb8 (fileoff = va-0x100000000 for __text? __text fileoff != 0)
# __text va 0x100000000? earlier: taddr used as fileoff==va-taddr mapping. Compute from sections.
import struct as st
ncmds = st.unpack_from('<I', ld, 16)[0]
off = 32
taddr = toff = None
for i in range(ncmds):
    cmd, cmdsize = st.unpack_from('<II', ld, off)
    if cmd == 0x19:
        nsects = st.unpack_from('<I', ld, off + 64)[0]
        so = off + 72
        for _ in range(nsects):
            sectname = ld[so:so+16].split(b'\0')[0].decode()
            segname = ld[so+16:so+32].split(b'\0')[0].decode()
            addr, size = st.unpack_from('<QQ', ld, so + 32)
            fileoff = st.unpack_from('<I', ld, so + 48)[0]
            if segname == '__TEXT' and sectname == '__text':
                taddr, toff = addr, fileoff
            so += 80
    off += cmdsize
print('\n__text va=0x%x fileoff=0x%x' % (taddr, toff))
for va in (0x10002dcb0, 0x10002dcb8):
    fo = toff + (va - taddr)
    w = st.unpack_from('<I', ld, fo)[0]
    # decode adrp
    if (w & 0x9F000000) == 0x90000000:
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = ((immhi << 2) | immlo)
        if imm & (1 << 20): imm -= (1 << 21)
        tgt = (va & ~0xFFF) + (imm << 12)
        print('  0x%x: raw=0x%08x adrp target=0x%x' % (va, w, tgt))
