"""Resolve helper 0x1002d7aec sink semantics:
(1) C-import stub names from ma_symtab.txt;
(2) objc stub selectors (adrp+add selref -> methname);
(3) class name at 0x1003feaf8 (getSharedInstance receiver)."""
import struct, pathlib, sys
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

MAD = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd')
SYM = pathlib.Path(r'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\ma_symtab.txt')

data = MAD.read_bytes()
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

# C imports
imports = {}
if SYM.exists():
    for line in SYM.read_text(encoding='utf-8', errors='replace').splitlines():
        parts = line.split()
        if len(parts) >= 2:
            try:
                imports[int(parts[0], 16)] = parts[1]
            except ValueError:
                pass
print(f'C imports available: {len(imports)}')

def read_va(va, n):
    fo = va - 0x100000000
    return data[fo:fo+n]

def cstr(va, n=200):
    b = read_va(va, n)
    z = b.find(b'\x00')
    return b[:z if z >= 0 else n].decode('utf-8', 'replace')

def decode_stub(va):
    """Return ('c', name) or ('sel', selector) or ('?', ...)."""
    if va in imports:
        return ('c', imports[va])
    # objc stub pattern: adrp x1, page ; add x1, x1, #off ; b _objc_msgSend
    insns = list(md.disasm(read_va(va, 24), va))
    if len(insns) >= 2 and insns[0].mnemonic == 'adrp' and insns[1].mnemonic == 'add':
        # resolve target
        w = struct.unpack('<I', read_va(va, 4))[0]
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= (1 << 21)
        page = (va & ~0xFFF) + (imm << 12)
        # add imm
        w2 = struct.unpack('<I', read_va(va + 4, 4))[0]
        imm12 = (w2 >> 10) & 0xFFF
        if (w2 >> 22) & 1:
            imm12 <<= 12
        selref = page + imm12
        # selref -> selector cstring (fixup-encoded pointer)
        try:
            q = struct.unpack('<Q', read_va(selref, 8))[0]
            tgt = q & 0x0000FFFFFFFFFFFF
            if 0x100000000 <= tgt < 0x100400000:
                s = cstr(tgt, 120)
                if s and all(32 <= ord(c) < 127 for c in s):
                    return ('sel', s, hex(selref))
        except Exception:
            pass
    return ('?', hex(va))

# ---- (1) helper C imports + objc selectors ----
helper_calls = [0x10034f01c, 0x10034ef0c, 0x100350c00, 0x10034f00c,
                0x1003508a0, 0x1003512a0, 0x10034f04c, 0x100352420]
print('\n=== helper call targets ===')
for va in helper_calls:
    r = decode_stub(va)
    print(f'  {hex(va)}: {r}')

# ---- (2) class at 0x1003feaf8 ----
print('\n=== class @ 0x1003feaf8 ===')
cls = 0x1003feaf8
q = struct.unpack('<QQQQQQQQ', read_va(cls, 64))
print(f'  isa={hex(q[0])} super={hex(q[1])} cache={hex(q[2])} vtable={hex(q[3])} data={hex(q[4])}')
data_ptr = q[4] & 0x0000FFFFFFFFFFFF
# class_ro: name at +24
try:
    ro_flags, ro_start, ro_size, ro_res = struct.unpack('<IIII', read_va(data_ptr, 16))
    ivarlayout, nameptr = struct.unpack('<QQ', read_va(data_ptr + 16, 16))
    name_va = nameptr & 0x0000FFFFFFFFFFFF
    print(f'  ro@{hex(data_ptr)}: flags={hex(ro_flags)} instStart={ro_start} instSize={ro_size}')
    print(f'  name ptr={hex(nameptr)} -> {cstr(name_va)!r}')
except Exception as e:
    print(f'  ro parse err: {e}')

# ---- (3) other selectors seen in _main / helper ----
print('\n=== more objc stubs ===')
for va in (0x10034fdc0, 0x10034fac0, 0x10034fd20, 0x10034fd00, 0x100350680,
           0x1003507a0, 0x1003503e0, 0x100351580, 0x100350540, 0x10034fc80,
           0x100350e80, 0x1003526e0, 0x100351220, 0x10034f04c, 0x10034f10c,
           0x10034e84c, 0x10034e8ac, 0x10034ef4c, 0x10034ecdc, 0x10034f02c,
           0x10034e33c, 0x10034e32c, 0x10034e30c, 0x10034f01c):
    r = decode_stub(va)
    print(f'  {hex(va)}: {r}')
