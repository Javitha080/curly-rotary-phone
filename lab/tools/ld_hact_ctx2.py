"""Dump lockdownd context around hactivation cfstring refs + identify unknown cfstrings."""
import struct

LD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd'

def rd(va, n):
    fo = va - 0x100000000
    with open(LD, 'rb') as f:
        f.seek(fo)
        return f.read(n)

def dis32(word):
    # minimal: classify
    if (word >> 24) & 0x1F == 0x10:
        immlo = (word >> 29) & 3
        immhi = (word >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20): imm -= (1 << 21)
        return f'adrp x{word & 0x1F}, #page+{imm<<12:#x}'
    if (word & 0xFFC00000) == 0x91000000:
        imm12 = (word >> 10) & 0xFFF
        if (word >> 22) & 1: imm12 <<= 12
        return f'add x{word & 0x1F}, x{(word>>5)&0x1F}, #{imm12:#x}'
    if (word & 0xFFC00000) == 0x52800000:
        return f'mov w{word & 0x1F}, #{((word>>5)&0xFFFF) << ((word>>21)&1):#x}'
    if (word & 0xFC000000) == 0x94000000:
        imm = word & 0x03FFFFFF
        if imm & 0x02000000: imm -= 0x04000000
        return f'bl ?'
    if (word & 0xFF000000) == 0x54000000:
        return f'b.cond #{word & 0xFFFF}'
    if (word & 0xFF000000) == 0x14000000:
        imm = word & 0x03FFFFFF
        if imm & 0x02000000: imm -= 0x04000000
        return f'b ?'
    if (word & 0xFFE0FC00) == 0xAA0003E0:
        return f'mov x{word & 0x1F}, x{(word>>16)&0x1F}'
    if (word & 0xFFC00000) == 0xF9400000:
        return f'ldr x{word & 0x1F}, [x{(word>>5)&0x1F}, #{((word>>10)&0xFFF)*8:#x}]'
    if (word & 0xFFC00000) == 0xF9000000:
        return f'str x{word & 0x1F}, [x{(word>>5)&0x1F}, #{((word>>10)&0xFFF)*8:#x}]'
    if (word & 0xFF800000) == 0x94000000 or (word & 0xFC000000) == 0x94000000:
        return 'bl'
    if word == 0xD65F03C0: return 'ret'
    if (word & 0xFFE0FC1F) == 0xAA000000: return f'orr/and-logic'
    if (word & 0xFF000000) == 0x52800000: return f'movz w'
    if (word & 0xFFE00000) == 0x71000000: return f'cmp w, #{(word>>10)&0xFFF}'
    if (word & 0xFFE00000) == 0xF1000000: return f'cmp x, #{(word>>10)&0xFFF}'
    if (word & 0xFF000000) == 0x54000000: return 'b.cond'
    if (word & 0xFF000000) == 0x34000000: return f'cbz w, ?'
    if (word & 0xFF000000) == 0xB4000000: return f'cbz x, ?'
    if (word & 0xFF000000) == 0x35000000: return f'cbnz w, ?'
    if (word & 0xFF000000) == 0xB5000000: return f'cbnz x, ?'
    if (word & 0xFFE0001F) == 0x11000000 or (word & 0xFFC00000) == 0x11000000:
        return f'add w'
    if (word & 0xFF800000) == 0x52800000: return 'mov w'
    if (word & 0xFF800000) == 0xD2800000: return 'mov x'
    return f'.inst {word:#010x}'

def cfstr_data(va):
    raw = rd(va, 32)
    flags, ptr, length = struct.unpack_from('<QQQ', raw, 0)
    fo = ptr & 0x0000FFFFFFFFFFFF
    # read cstring at file offset fo (cfstring data = file offset per prior decode)
    s = b''
    with open(LD, 'rb') as f:
        f.seek(fo)
        while len(s) < 200:
            c = f.read(1)
            if c in (b'\x00', b''): break
            s += c
    return flags, length, s.decode('utf-8', 'replace')

def main():
    # identify unknown cfstrings
    print('=== cfstring identification ===')
    for va in (0x1000cdaa0, 0x1000cdc40, 0x1000cdfa0, 0x1000cdd80,
               0x1000cdb00, 0x1000cdb20, 0x1000cdbe0, 0x1000cdcc0):
        try:
            flags, ln, s = cfstr_data(va)
            print(f'  {hex(va)}: len={ln} flags={hex(flags)} {s!r}')
        except Exception as e:
            print(f'  {hex(va)}: ERR {e}')

    # context dump around ShouldHactivate use
    print('\n=== context around 0x10002b84c (ShouldHactivate) ===')
    for va in range(0x10002b800, 0x10002b900, 4):
        w = struct.unpack('<I', rd(va, 4))[0]
        mark = ' <== ' if va == 0x10002b84c else ''
        print(f'  {hex(va)}: {dis32(w)}{mark}')

    # context around product_type/has_telephony log site
    print('\n=== context around 0x10002b9a8-0x10002ba30 ===')
    for va in range(0x10002b980, 0x10002ba40, 4):
        w = struct.unpack('<I', rd(va, 4))[0]
        print(f'  {hex(va)}: {dis32(w)}')

if __name__ == '__main__':
    main()
