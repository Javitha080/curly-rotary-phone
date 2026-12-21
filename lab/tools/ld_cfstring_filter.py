import struct, pathlib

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
cf_addr = cf_off = cf_size = None
for seg, sect, addr, size, fileoff in secs:
    if sect == '__cfstring':
        cf_addr, cf_off, cf_size = addr, fileoff, size

# Decode each cfstring entry: data at +16 (fixup-encoded), length at +24
# The data field format: high 16 bits = 0x0010 (chained fixup marker), low 48 bits = file offset
# __TEXT has fileoff=0, VM=0x100000000, so file offset = low 48 bits directly
print(f'__cfstring: va=0x{cf_addr:x} fo=0x{cf_off:x} size=0x{cf_size:x}')
print(f'Decoding {cf_size // 32} cfstring entries...')
print()

for fo_off in range(0, cf_size - 32, 32):
    entry_va = cf_addr + fo_off
    raw_data = struct.unpack_from('<Q', ld, cf_off + fo_off + 16)[0]
    length = struct.unpack_from('<Q', ld, cf_off + fo_off + 24)[0]
    
    # Decode: low 48 bits = file offset (for __TEXT strings)
    file_offset = raw_data & 0xFFFFFFFFFFFF
    
    if 0 <= file_offset < len(ld):
        end = ld.index(b'\x00', file_offset)
        s = ld[file_offset:end].decode('utf-8', 'replace')
        # Only print interesting ones
        if any(kw in s.lower() for kw in ['hactivate', 'should_h', 'brick', 'machine', 'override', 'dev.board', 'product_type', 'has_telephony', 'baseband', 'activation', 'factory', 'setupdone', 'setupfinished']):
            print(f'  0x{entry_va:x}: len={length} fo=0x{file_offset:x} -> "{s}"')
