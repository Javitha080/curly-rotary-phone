import struct, pathlib
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

ld = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd').read_bytes()

def cstr_at(va, maxlen=120):
    fo = va - 0x100000000
    if 0 <= fo < len(ld):
        try:
            end = ld.index(b'\x00', fo)
            return ld[fo:end][:maxlen].decode('utf-8', 'replace')
        except Exception:
            return None
    return None

print('=== strings at page 0x1000a5000 offsets ===')
for off in (0xa1f, 0xa79, 0xa89, 0xac8, 0xada, 0xaa7, 0xb02, 0x9ea, 0xa68):
    va = 0x1000a5000 + off
    print('  0x%x: %r' % (va, cstr_at(va)))

print('\n=== strings at page 0x1000a3000 offsets (for comparison) ===')
for off in (0xa1f, 0xa79, 0xa89, 0xac8, 0xada, 0xaa7, 0xb02, 0x9ea, 0xa68):
    va = 0x1000a3000 + off
    print('  0x%x: %r' % (va, cstr_at(va)))

print('\n=== pointer table at 0x1000bd000 (entries used by code) ===')
for off in (0x9d8, 0xe88, 0xe90, 0xe98, 0x3e0, 0xa60, 0xa68, 0x2d0, 0xa90, 0xae8, 0xa98, 0xaf0, 0xaa0, 0xaf8, 0xac8, 0xab0, 0xb10, 0x398, 0x3a0, 0xca0, 0xcb0, 0xa00):
    va = 0x1000bd000 + off
    fo = va - 0x100000000
    if 0 <= fo + 8 <= len(ld):
        ptr = struct.unpack_from('<Q', ld, fo)[0]
        s = cstr_at(ptr, 80) if 0x100000000 <= ptr < 0x100100000 else None
        print('  0x%x: -> 0x%x  %r' % (va, ptr, s))

# scan whole file for raw 8-byte pointers to hactivation string VAs
print('\n=== raw 8-byte pointer scan for key string VAs ===')
want = {}
for page in (0x1000a3000, 0x1000a5000):
    for off, name in ((0x9ea, 'ShouldHactivate'), (0xada, 'has_telephony fmt'), (0xaa7, 'no override detected'),
                      (0xb02, 'baseband_class fmt'), (0xa89, 'we are overriding'), (0xa68, 'dev board'),
                      (0xac8, 'product_type'), (0xa79, 'str@+a79')):
        want[struct.pack('<Q', page + off)] = '%s @0x%x' % (name, page + off)
hits = {}
for i in range(0, len(ld) - 8, 8):
    chunk = ld[i:i+8]
    if chunk in want:
        hits.setdefault(want[chunk], []).append(hex(i))
for k in sorted(hits):
    print('  %-40s fileoffs=%s' % (k, hits[k][:10]))

# also unaligned scan (pointers in structs may be at +16 in CFString = aligned anyway; but check +4..)
print('\n=== unaligned pointer scan (step 1) for ShouldHactivate only ===')
pat = struct.pack('<Q', 0x1000a39ea)
idx = ld.find(pat)
while idx != -1:
    print('  fileoff 0x%x' % idx)
    idx = ld.find(pat, idx + 1)
pat2 = struct.pack('<Q', 0x1000a59ea)
idx = ld.find(pat2)
while idx != -1:
    print('  (a5 page) fileoff 0x%x' % idx)
    idx = ld.find(pat2, idx + 1)
