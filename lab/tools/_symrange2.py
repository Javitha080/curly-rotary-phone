import struct, pathlib, sys

p = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
d = p.read_bytes()
magic, cputype, cpusub, filetype, ncmds, sizeofcmds, flags, res = struct.unpack_from('<IiiIIIII', d, 0)
off = 32
syms = []
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from('<II', d, off)
    if cmd == 0x2:
        symoff, nsyms, stroff, strsize = struct.unpack_from('<IIII', d, off + 8)
        for i in range(nsyms):
            n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from('<IBBHQ', d, symoff + i * 16)
            e = d.find(b'\x00', stroff + n_strx)
            syms.append((d[stroff + n_strx:e].decode('latin1'), n_value, n_type))
    off += cmdsize

mode = sys.argv[1] if len(sys.argv) > 1 else 'range'
if mode == 'range':
    lo, hi = int(sys.argv[2], 16), int(sys.argv[3], 16)
    for n, v, t in sorted(syms, key=lambda x: x[1]):
        if lo <= v < hi:
            print(hex(v), hex(t), n)
elif mode == 'name':
    pat = sys.argv[2].lower()
    for n, v, t in sorted(syms, key=lambda x: x[1]):
        if pat in n.lower():
            print(hex(v), hex(t), n)
