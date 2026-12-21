"""Disasm mad -[DeviceType init] 0x1002eb6c8 .. +0x800 with cfstring/cstring annotation,
focusing on the ShouldHactivate pref read (init+0x5a4=0x1002ebc6c) and
.hactivateoff check (init+0x6a8=0x1002ebd70)."""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

MAD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
OUT = r'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\devicetype-init.txt'

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

with open(MAD, 'rb') as f:
    data = f.read()

def parse_symtab(data):
    ncmds = struct.unpack_from('<I', data, 16)[0]
    off = 32
    symoff = stroff = None
    nsyms = 0
    for _ in range(ncmds):
        cmd, cmdsz = struct.unpack_from('<II', data, off)
        if cmd == 0x2:
            symoff, nsyms, stroff, strsize = struct.unpack_from('<IIII', data, off+8)
        off += cmdsz
    syms = []
    for i in range(nsyms):
        so = symoff + i * 16
        n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from('<IBBhQ', data, so)
        if n_value:
            end = data.find(b'\x00', stroff + n_strx)
            syms.append((n_value, data[stroff+n_strx:end].decode('utf-8', 'replace')))
    syms.sort()
    return syms

syms = parse_symtab(data)

def sym_le(va):
    best = None
    for v, n in syms:
        if v == va:
            return n
        if v < va:
            best = (v, n)
        else:
            break
    return f'{best[1]}+{va-best[0]:#x}' if best else '?'

def cfstr_at(va):
    fo = va - 0x100000000
    if not (0 <= fo < len(data) - 32):
        return None
    for q in struct.unpack_from('<QQQQ', data, fo):
        if (q >> 48) == 0x0010:
            cfo = q & 0x0000FFFFFFFFFFFF
            if cfo < len(data):
                end = data.find(b'\x00', cfo)
                if 0 < end - cfo < 300:
                    s = data[cfo:end].decode('utf-8', 'replace')
                    if all(32 <= ord(c) < 127 or c in '\n\t' for c in s):
                        return s
    return None

def resolve_adrp_add(va, window=6):
    fo = va - 0x100000000
    w = struct.unpack_from('<I', data, fo)[0]
    if (w >> 24) & 0x1F != 0x10 or (w & 0x80000000) == 0:
        return None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    page = (va & ~0xFFF) + (imm << 12)
    rd = w & 0x1F
    for k in range(1, window):
        w2 = struct.unpack_from('<I', data, fo + 4*k)[0]
        if (w2 & 0xFFC00000) == 0x91000000 and ((w2 >> 5) & 0x1F) == rd:
            imm12 = (w2 >> 10) & 0xFFF
            if (w2 >> 22) & 1:
                imm12 <<= 12
            return page + imm12
        if (w2 & 0xFC000000) in (0x94000000, 0x14000000):
            break
    return None

start = 0x1002eb6c8
end = 0x1002ec000
lines = []
fo = start - 0x100000000
for insn in md.disasm(data[fo:fo+(end-start)], start):
    line = f'{hex(insn.address)}: {insn.mnemonic:8s} {insn.op_str}'
    if insn.mnemonic in ('adrp', 'add'):
        t = resolve_adrp_add(insn.address)
        if t:
            s = cfstr_at(t)
            if s:
                line += f'  ; {s!r}'
            elif 0x100000000 <= t < 0x100400000:
                # maybe raw cstring
                cfo = t - 0x100000000
                if cfo < len(data):
                    e = data.find(b'\x00', cfo)
                    if 0 < e - cfo < 120:
                        seg = data[cfo:e]
                        if all(32 <= c < 127 for c in seg):
                            line += f'  ; cstr={seg.decode()!r}'
                        else:
                            line += f'  ; {hex(t)}'
                    else:
                        line += f'  ; {hex(t)}'
                else:
                    line += f'  ; {hex(t)}'
            else:
                line += f'  ; {hex(t)}'
    if insn.mnemonic in ('bl', 'b', 'cbz', 'cbnz', 'tbz', 'tbnz') or insn.mnemonic.startswith('b.'):
        if '#' in insn.op_str:
            try:
                t = int(insn.op_str.rsplit('#', 1)[1], 0)
                line += f'  ; -> {hex(t)} {sym_le(t)}'
            except ValueError:
                pass
    lines.append(line)

with open(OUT, 'w', encoding='utf-8') as f:
    f.write('\n'.join(lines))
print(f'wrote {len(lines)} insns -> {OUT}')

# also: find the init symbol exactly
for v, n in syms:
    if 'DeviceType' in n and 'init' in n:
        print(f'  sym: {hex(v)} {n}')
