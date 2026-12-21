import pathlib

ld = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd').read_bytes()

# Decode the cfstring data pointers (fixup-encoded: low 48 bits = file offset)
# and read the actual strings at those offsets.
# cfstring entry layout: {isa, info, data, length} at 32-byte stride
# data field at entry+16, length at entry+24

cfstrings_to_decode = {
    0xcdca0: ('cf2a0', 'should_hactivate', 0xa4c31, 31),
    0xcdcc0: ('cf2c0', 'has_telephony', 0xa4c51, 13),
    0xcde40: ('cf440', 'baseband_class', 0xa4c71, 21),
    0xcd080: ('cf080', 'dev-board', 0xa4c91, 21),
}

# Read the __cfstring section properly
import struct
def sections(data):
    ncmds = struct.unpack_from('<I', data, 16)[0]
    off = 32; out = []
    for i in range(ncmds):
        cmd, cmdsize = struct.unpack_from('<II', data, off)
        if cmd == 0x19:  # LC_SEGMENT_64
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

print(f'__cfstring: va=0x{cf_addr:x} fo=0x{cf_off:x} size=0x{cf_size:x}')

# Decode each cfstring entry: data at +16 (fixup-encoded), length at +24
# Fixup encoding: high 16 bits = 0x0010, low 48 bits = actual VA (or file offset for __TEXT)
print('\n=== cfstring entries (decoded) ===')
for fo_off in range(0, cf_size - 32, 32):
    entry_va = cf_addr + fo_off
    raw_data = struct.unpack_from('<Q', ld, cf_off + fo_off + 16)[0]
    length = struct.unpack_from('<Q', ld, cf_off + fo_off + 24)[0]
    
    # Decode fixup: top16 = marker (0x0010), low 48 bits = target
    actual_ptr = raw_data & 0xFFFFFFFFFFFF

    # low48 may be the raw file offset (for __TEXT-resident cstrings) or a VA
    fo = None
    if 0 <= actual_ptr < len(ld):
        fo = actual_ptr
    elif 0 <= (actual_ptr - 0x100000000) < len(ld):
        fo = actual_ptr - 0x100000000

    if fo is not None:
        end = ld.index(b'\x00', fo)
        raw_bytes = ld[fo:fo + length]  # exact length field
        s_exact = raw_bytes.decode('utf-8', 'replace')
        s_cstr = ld[fo:end].decode('utf-8', 'replace')
        mark = 'OK' if len(s_cstr) == length else 'LEN_MISMATCH'
        print(f'  cfstring 0x{entry_va:x}: fo=0x{fo:x} len={length} [{mark}] exact="{s_exact}" cstr="{s_cstr}"')
    else:
        print(f'  cfstring 0x{entry_va:x}: ptr=0x{actual_ptr:x} len={length} -> (out of range)')
