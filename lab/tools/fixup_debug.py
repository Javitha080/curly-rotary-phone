"""Debug chained-fixups string pool: dump header fields, raw pool bytes,
first import entries; try alternate name_off layouts."""
import struct, pathlib

data = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd').read_bytes()

ncmds = struct.unpack_from('<I', data, 16)[0]
off = 32
fix = None
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from('<II', data, off)
    if cmd == 0x80000034:
        fix = struct.unpack_from('<II', data, off + 8)
    off += cmdsz
dataoff, datasize = fix
print(f'fixups dataoff={hex(dataoff)} datasize={hex(datasize)}')
hdr = data[dataoff:dataoff + 28]
ver, starts_off, imports_off, symbols_off, imports_count, imports_fmt, symbols_fmt = struct.unpack('<IIIIIII', hdr)
print(f'  ver={ver} starts={starts_off} imports={imports_off} symbols={symbols_off} count={imports_count} ifmt={imports_fmt} sfmt={symbols_fmt}')

sym_pool = dataoff + symbols_off
print(f'  sym_pool fileoff={hex(sym_pool)} first 80 bytes: {data[sym_pool:sym_pool+80]!r}')
print(f'  pool+16: {data[sym_pool+16:sym_pool+96]!r}')

imp_base = dataoff + imports_off
print(f'  imports first 24 bytes hex: {data[imp_base:imp_base+24].hex()}')

# try fmt1 stride 3, name_off = (v>>9)&0x7fff
for i in range(6):
    b = data[imp_base + i*3: imp_base + i*3 + 3]
    v = b[0] | (b[1] << 8) | (b[2] << 16)
    lib = v & 0xFF
    weak = (v >> 8) & 1
    noff = (v >> 9) & 0x7FFF
    s = data[sym_pool + noff: sym_pool + noff + 60]
    z = s.find(b'\x00')
    print(f'  imp[{i}] raw={b.hex()} lib={lib} weak={weak} name_off={noff} -> {s[:z] if 0 < z < 60 else s!r}')
