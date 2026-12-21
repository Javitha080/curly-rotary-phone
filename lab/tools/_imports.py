import struct, pathlib

p = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
d = p.read_bytes()
magic, cputype, cpusub, filetype, ncmds, sizeofcmds, flags, res = struct.unpack_from('<IiiIIIII', d, 0)
off = 32
dylibs = []
symtab = None
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from('<II', d, off)
    if cmd == 0xc:  # LC_LOAD_DYLIB
        nameoff = struct.unpack_from('<I', d, off + 8)[0]
        e = d.find(b'\x00', off + nameoff)
        dylibs.append(d[off + nameoff:e].decode('latin1'))
    elif cmd == 0x2:
        symtab = struct.unpack_from('<IIII', d, off + 8)
    off += cmdsize

print('dylibs:')
for i, n in enumerate(dylibs, 1):
    print(i, n)

symoff, nsyms, stroff, strsize = symtab
names = ['xtiKg', 'TcswZQtsc8hw', 'ZyNF2D9', 'ewFHQ', 'mbdz5ztWyQD', 'NAAB']
for i in range(nsyms):
    n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from('<IBBHQ', d, symoff + i * 16)
    e = d.find(b'\x00', stroff + n_strx)
    name = d[stroff + n_strx:e].decode('latin1')
    base = name[1:] if name.startswith('_') else name
    if base in names:
        lib = n_desc >> 8
        ln = dylibs[lib - 1] if 1 <= lib <= len(dylibs) else f'ordinal {lib}'
        print(f'{name:16s} type=0x{n_type:02x} ord={lib} -> {ln}')
