"""Decode DATA_CONST const slots used by FactoryActivated readers (fixed:
prefer cfstring-struct follow, drop bogus slots, debug lengths)."""
import pathlib, struct

data = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd').read_bytes()
print(f'file len = {len(data):#x}')

def rv(va, n):
    fo = va - 0x100000000
    if fo < 0 or fo + n > len(data):
        return b''
    return data[fo:fo+n]

def cstr(va, n=200):
    b = rv(va, n)
    z = b.find(b'\x00')
    if z < 0:
        return None
    s = b[:z].decode('utf-8', 'replace')
    return s if all(32 <= ord(c) < 127 for c in s) else None

def dec(v):
    if (v >> 62) & 1:
        return ('bind', v & 0xFFFF)
    return ('va', 0x100000000 + (v & 0xFFFFFFFF))

def cfstr(va):
    best = None
    for i in range(4):
        b = rv(va + i * 8, 8)
        if len(b) < 8:
            continue
        q = struct.unpack('<Q', b)[0]
        k, v = dec(q)
        if k == 'va':
            s = cstr(v, 300)
            if s and len(s) >= 2 and (best is None or len(s) > len(best)):
                best = s
    return best

SLOTS = [0x1003d1348, 0x1003d1350, 0x1003d1668, 0x1003d19f0, 0x1003d19f8,
         0x1003d19e8, 0x1003d19c0, 0x1003d1a68, 0x1003d120, 0x1003d9f0,
         0x1003d1a68]

for s in SLOTS:
    b = rv(s, 8)
    if len(b) < 8:
        print(f'  slot {hex(s)}: UNREADABLE (rv len {len(b)})')
        continue
    q = struct.unpack('<Q', b)[0]
    k, v = dec(q)
    if k == 'va':
        cfs = cfstr(v)
        direct = cstr(v, 120)
        print(f'  slot {hex(s)}: -> {hex(v)} cfstr={cfs!r} direct={direct!r}')
    else:
        print(f'  slot {hex(s)}: raw={hex(q)} bind#{v}')

print('\n--- const page 0x1003d1000..0x1003d1b00 cfstring decode ---')
for a in range(0x1003d1000, 0x1003d1b00, 8):
    b = rv(a, 8)
    if len(b) < 8:
        print(f'  UNREADABLE at {hex(a)} (rv len {len(b)})')
        break
    q = struct.unpack('<Q', b)[0]
    if q == 0:
        continue
    k, v = dec(q)
    if k == 'va':
        s = cfstr(v)
        if s and 2 <= len(s) <= 90:
            print(f'  {hex(a)}: {s!r}')
