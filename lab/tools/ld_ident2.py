"""Identify unknown lockdownd cstrings + cfstrings in get_device_type_internal,
especially the 'DEV' suffix file path (cstring @0x1000a3a3f)."""
import struct

LD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd'

def rd(fo, n):
    with open(LD, 'rb') as f:
        f.seek(fo)
        return f.read(n)

def cstr_va(va, n=200):
    b = rd(va - 0x100000000, n)
    z = b.find(b'\x00')
    return b[:z if z >= 0 else n].decode('utf-8', 'replace')

def cfstr(va):
    raw = rd(va - 0x100000000, 32)
    q0, q1, q2, q3 = struct.unpack('<QQQQ', raw)
    out = {'q': [hex(x) for x in (q0, q1, q2, q3)]}
    for q in (q0, q1, q2, q3):
        if (q >> 48) == 0x0010:
            fo = q & 0x0000FFFFFFFFFFFF
            b = rd(fo, 400)
            z = b.find(b'\x00')
            out['str'] = b[:z if z >= 0 else 400].decode('utf-8', 'replace')
        if 0 < q < 500:
            out['len'] = q
    return out

print('=== cstrings ===')
for va in (0x1000a392d, 0x1000a39fa, 0x1000a3a17, 0x1000a3a3f, 0x1000a39ea):
    try:
        print(f'  {hex(va)}: {cstr_va(va)!r}')
    except OSError as e:
        print(f'  {hex(va)}: INVALID {e}')

# also dump the raw region 0x1000a3900-0x1000a3ac0 to see all cstrings in order
print('\n=== raw cstring region 0x1000a3900-0x1000a3b40 ===')
blob = rd(0xa3900, 0x240)
i = 0
while i < len(blob):
    if blob[i] == 0:
        i += 1
        continue
    z = blob.find(b'\x00', i)
    if z < 0:
        break
    s = blob[i:z]
    if all(32 <= c < 127 or c in (9, 10) for c in s) and len(s) >= 3:
        print(f'  {hex(0x1000a3900+i)}: {s.decode()!r}')
    i = z + 1

print('\n=== cfstrings ===')
for va in (0x1000c8fa0, 0x1000cdc00, 0x1000cdc20, 0x1000cdc60, 0x1000cdc40,
           0x1000cfaa0 if False else 0x1000cdbe0):
    try:
        info = cfstr(va)
        print(f'  {hex(va)}: len={info.get("len")} {info.get("str")!r}')
    except Exception as e:
        print(f'  {hex(va)}: ERR {e}')
