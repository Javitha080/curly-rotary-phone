import struct
BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
data = open(BIN,'rb').read()
CF_START, CF_END, CF_FOFF = 0x1003ec528, 0x1003f9bc8, 0x3ec528

def dump(va, n=4):
    off = va - 0x100000000
    print(f'\ncfstring @ 0x{va:x} (fileoff 0x{off:x}):')
    for k in range(n):
        q = struct.unpack_from('<Q', data, off + 8*k)[0]
        print(f'   +{8*k:2d} = 0x{q:016x}   {q}')
    # try interpret qword3 as cstring
    for idx in (1,2,3):
        p = struct.unpack_from('<Q', data, off + 8*idx)[0]
        if 0x1003b4403 <= p < 0x1003c3581:
            s_off = p - 0x100000000
            end = data.find(b'\x00', s_off, s_off+200)
            print(f'   -> qword{idx} looks like a __cstring ptr: 0x{p:x} = {data[s_off:end]!r}')

dump(0x1003ee008)

# how many cfstring entries hold a value in __cstring range as a RAW pointer?
raw = 0
packed = 0
samples = []
for a in range(CF_START, CF_END, 32):
    off = a - 0x100000000
    p = struct.unpack_from('<Q', data, off + 24)[0]
    if 0x1003b4403 <= p < 0x1003c3581:
        raw += 1
        if len(samples) < 5: samples.append((a,p))
    else:
        packed += 1
print(f'\nentries with RAW __cstring ptr at +24: {raw}   other: {packed}')
for a,p in samples: print(f'   0x{a:x} -> 0x{p:x}')

# try +16 too
raw16=0
for a in range(CF_START, CF_END, 32):
    off = a - 0x100000000
    p = struct.unpack_from('<Q', data, off + 16)[0]
    if 0x1003b4403 <= p < 0x1003c3581: raw16 += 1
print(f'entries with RAW __cstring ptr at +16: {raw16}')
