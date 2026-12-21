"""Decode the logger sink of helper 0x1002d7aec:
(1) selrefs: 0x1003fde28 (class sel), 0x1003fe0a8 (instance sel), 0x1003fe508 (os_log stub sel)
(2) class name at 0x1003feaf8 via classlist/class_rw/class_ro chain
(3) format struct @ 0x1003ec5a8 (cfstring)
Pointer decode rule (empirical): 0xc000... = auth bind (low32=ordinal);
0x8000... = rebase (low32 = runtime offset -> VA = base(0x100000000)+off ... verify).
"""
import struct, pathlib
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

data = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd').read_bytes()
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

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

def decode_ptr(v):
    """return candidate VA(s) for a chained-fixup qword"""
    out = []
    top = v >> 48
    low32 = v & 0xFFFFFFFF
    low36 = v & 0xFFFFFFFFF
    if (v >> 63) and not ((v >> 62) & 1):
        # 0x8... rebase-ish: low32 offset
        out.append(('rebase32', 0x100000000 + low32))
        out.append(('rebase36', 0x100000000 + low36))
    elif (v >> 62) & 3 == 3:
        out.append(('bind', low32))
    else:
        out.append(('raw48', v & 0xFFFFFFFFFFFF))
        out.append(('off32', 0x100000000 + low32))
    return out

# ---- (1) selrefs ----
print('=== selrefs ===')
for name, addr in [('os_log_stub sel (0x100352420)', 0x1003fe000 + 0x508),
                   ('classmethod sel (0x1003508a0)', 0x1003fd000 + 0xe28),
                   ('instance sel (0x1003512a0)', 0x1003fe000 + 0xa8),
                   ('obj_msgSend sel (0x100350c00)', 0x1003fd000 + 0xf00),
                   ('0x10034fdc0 sel', 0x1003fd000 + 0xb70),
                   ('0x10034fac0 sel', 0x1003fd000 + 0xab0),
                   ('0x10034fd20 sel', 0x1003fd000 + 0xb48),
                   ('0x100350680 sel', 0x1003fd000 + 0xda0),
                   ('0x1003507a0 sel', 0x1003fd000 + 0xde8),
                   ('0x1003503e0 sel', 0x1003fd000 + 0xcf8),
                   ('0x100351580 sel', 0x1003fe000 + 0x160),
                   ('0x100350540 sel', 0x1003fd000 + 0xd50),
                   ('0x10034fc80 sel', 0x1003fd000 + 0xb20),
                   ('0x100350e80 sel', 0x1003fd000 + 0xfa0),
                   ('0x1003526e0 sel', 0x1003fe000 + 0x5b8),
                   ('0x100351220 sel', 0x1003fe000 + 0x88),
                   ('0x10034fd00 sel', 0x1003fd000 + 0xb40)]:
    q = struct.unpack('<Q', rv(addr, 8))[0]
    for kind, va in decode_ptr(q):
        s = cstr(va) if kind != 'bind' else None
        if s:
            print(f'  {name} @ {hex(addr)}: q={hex(q)} -> {kind} {hex(va)} {s!r}')
            break
    else:
        print(f'  {name} @ {hex(addr)}: q={hex(q)} cands={[(k, hex(v)) for k, v in decode_ptr(q)]}')

# ---- (2) class name ----
print('\n=== class @0x1003feaf8 ===')
q0 = struct.unpack('<QQQQQ', rv(0x1003feaf8, 40))
isa, super_, cache, vtable, dat = q0
print(f'  isa={hex(isa)} super={hex(super_)} cache={hex(cache)} vtable={hex(vtable)} data={hex(dat)}')
rw_va = 0x100000000 + (dat & 0xFFFFFFFF)
print(f'  rw candidate @ {hex(rw_va)}')
rw = rv(rw_va, 64)
print('  rw qwords:', ' '.join(hex(struct.unpack_from('<Q', rw, i)[0]) for i in range(0, 64, 8)))
# try ro pointer at +8 (with low-bit flags masked)
for off in (8, 16, 0, 24):
    if off + 8 > len(rw):
        continue
    v = struct.unpack_from('<Q', rw, off)[0]
    for kind, va in decode_ptr(v):
        if kind == 'bind':
            continue
        # class_ro_t in __DATA_CONST (0x1003d0000..0x1003fc000) or __DATA
        if 0x1003d0000 <= (va & ~7) <= 0x100404000:
            ro = rv(va & ~7, 48)
            if len(ro) < 32:
                continue
            flags, istart, isize, reserved = struct.unpack_from('<IIII', ro, 0)
            ivarlayout, nameptr = struct.unpack_from('<QQ', ro, 16)
            for k2, nva in decode_ptr(nameptr):
                s = cstr(nva)
                if s and len(s) < 80 and s.isidentifier() or (s and s.replace('_', '').isalnum()):
                    print(f'  ro @ {hex(va & ~7)} (off {off}): flags={hex(flags)} instSize={isize} name={s!r} (nameptr={hex(nameptr)})')
                    break

# ---- classlist: find who points at 0x1003feaf8 ----
print('\n=== classlist scan (find entry == 0x1003feaf8) ===')
# find __objc_classlist section via segments walk
ncmds = struct.unpack_from('<I', data, 16)[0]
off = 32
secs = []
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from('<II', data, off)
    if cmd == 0x19:  # LC_SEGMENT_64
        segname = data[off+8:off+24].split(b'\x00')[0].decode()
        nsects = struct.unpack_from('<I', data, off+64)[0]
        so = off + 72
        for _s in range(nsects):
            sname = data[so:so+16].split(b'\x00')[0].decode()
            sseg = data[so+16:so+32].split(b'\x00')[0].decode()
            addr, size = struct.unpack_from('<QQ', data, so+32)
            secs.append((sseg, sname, addr, size))
            so += 80
    off += cmdsz
for sseg, sname, addr, size in secs:
    if sname in ('__objc_classlist', '__objc_classname', '__objc_data', '__objc_const'):
        print(f'  {sseg}.{sname}: {hex(addr)} size {hex(size)}')

cl = [s for s in secs if s[1] == '__objc_classlist']
if cl:
    addr, size = cl[0][2], cl[0][3]
    for i in range(size // 8):
        v = struct.unpack_from('<Q', rv(addr + i*8, 8))[0]
        for kind, va in decode_ptr(v):
            if va == 0x1003feaf8:
                print(f'  classlist[{i}] -> 0x1003feaf8 (raw {hex(v)})')
                break

# ---- (3) format struct 0x1003ec5a8 ----
print('\n=== format struct @0x1003ec5a8 ===')
fq = struct.unpack('<QQQQ', rv(0x1003ec5a8, 32))
print('  ', ' '.join(hex(x) for x in fq))
for q in fq:
    for kind, va in decode_ptr(q):
        if kind == 'bind':
            continue
        s = cstr(va, 300)
        if s and len(s) > 2:
            print(f'  -> {kind} {hex(va)}: {s!r}')
            break
# also try cfstring interpretation: [flags/isa, ptr, ?, length]
if (fq[1] >> 48) == 0x0010:
    cfo = fq[1] & 0xFFFFFFFFFFFF
    print('  cfstring-style ptr ->', repr(cstr(0x100000000 + cfo, 300)))

# ---- (4) static os_log_t slot 0x1003fb258 ----
print('\n=== static 0x1003fb258 (receiver) ===')
v = struct.unpack('<Q', rv(0x1003fb258, 8))[0]
print('  raw', hex(v), decode_ptr(v))
for kind, va in decode_ptr(v):
    if kind != 'bind':
        s = cstr(va, 120)
        if s:
            print(f'  -> cstr {hex(va)}: {s!r}')

# ---- (5) context cstring 0x1003c2b93 (x20 from _main) ----
print('\n=== context cstring @0x1003c2b93 ===')
print(' ', repr(cstr(0x1003c2b93, 120)))

# ---- (6) helper's other static 0x1003fb238 ----
print('\n=== static 0x1003fb238 ===')
v = struct.unpack('<Q', rv(0x1003fb238, 8))[0]
print('  raw', hex(v), decode_ptr(v))

# ---- (7) what is the flag byte region: nearby statics 0x1003fb250..0x1003fb260 ----
print('\n=== statics 0x1003fb230..0x1003fb270 ===')
for a in range(0x1003fb230, 0x1003fb270, 8):
    v = struct.unpack('<Q', rv(a, 8))[0]
    print(f'  {hex(a)}: {hex(v)}')
