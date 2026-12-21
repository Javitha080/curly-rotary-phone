"""Raw-disasm the helper 0x1002d7aec call targets (shape identification:
dyld stub = adrp/ldr/br; objc stub = adrp/add/b) plus resolve chained-fixup
pointer decode for class @0x1003feaf8."""
import struct, pathlib
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

data = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd').read_bytes()
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

def rv(va, n):
    return data[va-0x100000000:va-0x100000000+n]

targets = [0x10034f01c, 0x10034ef0c, 0x100350c00, 0x10034f00c,
           0x1003508a0, 0x1003512a0, 0x10034f04c, 0x100352420,
           0x10034fdc0, 0x10034fac0, 0x10034fd20, 0x100350680,
           0x1003507a0, 0x1003503e0, 0x100351580, 0x100350540,
           0x10034fc80, 0x100350e80, 0x1003526e0, 0x100351220,
           0x10034f10c, 0x10034e84c, 0x10034e8ac, 0x10034ef4c,
           0x10034ecdc, 0x10034f02c, 0x10034e33c, 0x10034e32c,
           0x10034e30c, 0x10034fd00]

def decode_selref(va):
    """follow adrp+add in stub -> selref qword -> cstring"""
    w = struct.unpack('<I', rv(va, 4))[0]
    if (w >> 24) & 0x1F != 0x10:
        return None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    page = (va & ~0xFFF) + (imm << 12)
    w2 = struct.unpack('<I', rv(va+4, 4))[0]
    if (w2 & 0xFFC00000) != 0x91000000:
        return None
    imm12 = (w2 >> 10) & 0xFFF
    if (w2 >> 22) & 1:
        imm12 <<= 12
    selref = page + imm12
    q = struct.unpack('<Q', rv(selref, 8))[0]
    tgt = q & 0x0000FFFFFFFFFFFF
    if 0x100000000 <= tgt < 0x100400000:
        b = rv(tgt, 160)
        z = b.find(b'\x00')
        if 0 < z < 150:
            s = b[:z].decode('utf-8', 'replace')
            if all(32 <= ord(c) < 127 for c in s):
                return s
    return f'selref={hex(selref)} q={hex(q)}'

print('=== stub shapes ===')
for va in targets:
    insns = list(md.disasm(rv(va, 28), va))
    shape = ' | '.join(f'{i.mnemonic} {i.op_str}' for i in insns[:4])
    sel = None
    if insns and insns[0].mnemonic == 'adrp' and len(insns) > 1 and insns[1].mnemonic == 'add':
        sel = decode_selref(va)
    print(f'{hex(va)}: {shape}   sel={sel!r}')

# class-ish statics: 0x1003fb238 (helper load) and 0x1003feaf8
print('\n=== statics ===')
for addr in (0x1003fb238, 0x1003feaf8):
    q = struct.unpack('<QQQQ', rv(addr, 32))
    print(f'{hex(addr)}: ' + ' '.join(hex(v) for v in q))
    # chained rebase decode (arm64e): bind=bit63
    v = q[0]
    bind = (v >> 63) & 1
    if not bind:
        target = v & ((1 << 35) - 1)
        high8 = (v >> 35) & 0xFF
        print(f'  rebase target={hex(target)} high8={hex(high8)} -> {hex((high8 << 56) | target)}')
    else:
        ordinal = v & 0xFFFFFFFF
        print(f'  bind ordinal={ordinal}')
