"""Disassemble MALog logMessage:toSyslog: front half (0x1002d785c..0x1002d792c)
where the toSyslog branch decides file vs os_log sink."""
import struct, pathlib, re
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

def dec(v):
    if (v >> 62) & 1:
        return ('bind', v & 0xFFFF)  # auth bind: ordinal in low16
    return ('va', 0x100000000 + (v & 0xFFFFFFFF))

# import names (same parse as imports_fix)
ncmds = struct.unpack_from('<I', data, 16)[0]
off = 32
fix = None
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from('<II', data, off)
    if cmd == 0x80000034:
        fix = struct.unpack_from('<II', data, off + 8)
    off += cmdsz
dataoff, datasize = fix
hdr = data[dataoff:dataoff+28]
ver, starts_off, imports_off, symbols_off, imports_count, imports_fmt, symbols_fmt = struct.unpack('<IIIIIII', hdr)
sym_pool = dataoff + symbols_off
imp_base = dataoff + imports_off
ordinal_name = {}
for i in range(imports_count):
    v = struct.unpack_from('<I', data, imp_base + i * 4)[0]
    name_off = (v >> 9) & 0x7FFF
    b = data[sym_pool + name_off: sym_pool + name_off + 250]
    z = b.find(b'\x00')
    ordinal_name[i] = b[:z].decode('ascii', 'replace') if 0 < z < 250 else None

def adrp_target(sva):
    w = struct.unpack('<I', rv(sva, 4))[0]
    if (w >> 24) & 0x1F != 0x10:
        return None, None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    return ((sva) & ~0xFFF) + (imm << 12), w & 0x1F

stub_cname = {}
for sva in range(0x10034e1fc, 0x10034e1fc + 0x12f0, 16):
    page, rd = adrp_target(sva)
    if page is None:
        continue
    w2 = struct.unpack('<I', rv(sva + 4, 4))[0]
    if (w2 & 0xFFC00000) != 0x91000000 or ((w2 >> 5) & 0x1F) != rd:
        continue
    imm12 = (w2 >> 10) & 0xFFF
    if (w2 >> 22) & 1:
        imm12 <<= 12
    slot = page + imm12
    if not rv(slot, 8):
        continue
    q = struct.unpack('<Q', rv(slot, 8))[0]
    k, v = dec(q)
    if k == 'bind':
        stub_cname[sva] = ordinal_name.get(v, f'#{v}')

# objc stubs -> selectors
def sel_of(sva):
    page, rd = adrp_target(sva)
    if page is None:
        return None
    w2 = struct.unpack('<I', rv(sva + 4, 4))[0]
    if (w2 & 0xFFC00000) != 0xF9400000:
        return None
    off12 = ((w2 >> 10) & 0xFFF) << 3
    selref = page + off12
    if not rv(selref, 8):
        return None
    q = struct.unpack('<Q', rv(selref, 8))[0]
    k, v = dec(q)
    return cstr(v) if k == 'va' else None

OBJC_SEL = {}
for sva in range(0x10034f500, 0x10034f500 + 0x3260, 4):
    ins = rv(sva, 4)
    if len(ins) == 4 and (struct.unpack('<I', ins)[0] >> 24) & 0x1F == 0x10:
        s = sel_of(sva)
        if s:
            OBJC_SEL[sva] = s

START, END = 0x1002d785c, 0x1002d7930
fo = START - 0x100000000
lines = []
for insn in md.disasm(data[fo:fo + (END - START)], START):
    line = f'  {hex(insn.address)}: {insn.mnemonic:8s} {insn.op_str}'
    if insn.mnemonic in ('bl', 'b', 'cbz', 'cbnz', 'tbz', 'tbnz') or insn.mnemonic.startswith('b.'):
        if '#' in insn.op_str:
            try:
                t = int(insn.op_str.rsplit('#', 1)[1], 0)
                nm = stub_cname.get(t) or OBJC_SEL.get(t)
                line += f'  ; -> {hex(t)} {nm or ""}'
            except ValueError:
                pass
    lines.append(line)

for i, l in enumerate(lines):
    m = re.match(r'\s+(0x[0-9a-f]+): adrp\s+x(\d+), #0x([0-9a-f]+)', l)
    if m:
        page = int(m.group(3), 16)
        rd = m.group(2)
        for k2 in range(i + 1, min(i + 5, len(lines))):
            m2 = re.match(rf'\s+(0x[0-9a-f]+): add\s+x{rd}, x{rd}, #0x([0-9a-f]+)', lines[k2])
            if m2:
                t = page + int(m2.group(2), 16)
                s = cstr(t, 200)
                if s:
                    lines[k2] += f'  ; {s!r}'
                break
            m3 = re.match(rf'\s+(0x[0-9a-f]+): ldr\s+x{rd}, \[x{rd}, #0x([0-9a-f]+)\]', lines[k2])
            if m3:
                t = page + int(m3.group(2), 16)
                if rv(t, 8):
                    q = struct.unpack('<Q', rv(t, 8))[0]
                    k3, v3 = dec(q)
                    if k3 == 'va':
                        s = cstr(v3, 120)
                        lines[k2] += f'  ; static={hex(t)}->{s!r}'
                break

print('\n'.join(lines))
