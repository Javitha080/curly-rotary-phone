"""Debug MALog method list: raw bytes + relative pointer candidates."""
import struct, pathlib

data = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd').read_bytes()

def rv(va, n):
    fo = va - 0x100000000
    if fo < 0 or fo + n > len(data):
        return b''
    return data[fo:fo+n]

def cstr(va, n=120):
    b = rv(va, n)
    z = b.find(b'\x00')
    if z < 0:
        return None
    s = b[:z].decode('utf-8', 'replace')
    return s if all(32 <= ord(c) < 127 for c in s) else None

methods = 0x100352bd8
hdr = rv(methods, 8)
print('header bytes:', hdr.hex())
entsize_flags, count = struct.unpack('<II', hdr)
print(f'entsize_flags={hex(entsize_flags)} count={count}')
for i in range(count):
    eoff = methods + 8 + i * 12
    raw = rv(eoff, 12)
    a, b, c = struct.unpack('<iii', raw)
    cands = []
    for base_label, nva in (('eoff+0', eoff + a), ('eoff+4', eoff + 4 + a), ('methods+8+i*?', eoff - 4 + a)):
        s = cstr(nva)
        if s and len(s) < 60:
            cands.append((base_label, hex(nva), s))
    imp8 = eoff + 8 + c
    imp4 = eoff + 4 + c
    print(f'  [{i}] eoff={hex(eoff)} raw={raw.hex()} rel=({a},{b},{c}) name_cands={cands} imp8={hex(imp8)} imp4={hex(imp4)}')

# also scan __TEXT.__objc_methname section range: find via sections? quick: search known selectors
for sel in (b'logMessage:toSyslog:\x00', b'getSharedInstance\x00'):
    fo = data.find(sel)
    print(f'sel {sel!r} at va {hex(0x100000000 + fo) if fo >= 0 else None}')
