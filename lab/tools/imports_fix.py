"""(1) Fix chained-fixups import parse (DYLD_CHAINED_IMPORT = packed 3-byte
entries: lib:8, weak:1, name:15) -> map auth stubs to C names.
(2) Read __data statics 0x1003FEE20..0x1003FEE48 (path/dir/component strings).
(3) Re-annotate MALog logMessage block (0x1002d792c..0x1002d7a4c) with names."""
import struct, pathlib, re
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

data = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd').read_bytes()
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

def rv(va, n):
    fo = va - 0x100000000
    if fo < 0 or fo + n > len(data):
        return b''
    return data[fo:fo+n]

def cstr(va, n=250):
    b = rv(va, n)
    z = b.find(b'\x00')
    if z < 0:
        return None
    s = b[:z].decode('utf-8', 'replace')
    return s if all(32 <= ord(c) < 127 for c in s) else None

def dec(v):
    if (v >> 62) & 1:
        return ('bind', v & 0xFFFFFFFF)
    return ('va', 0x100000000 + (v & 0xFFFFFFFF))

# ---- (1) imports (packed 3-byte) ----
ncmds = struct.unpack_from('<I', data, 16)[0]
off = 32
fix = None
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from('<II', data, off)
    if cmd == 0x80000034:
        fix = struct.unpack_from('<II', data, off+8)
    off += cmdsz
dataoff, datasize = fix
hdr = data[dataoff:dataoff+28]
ver, starts_off, imports_off, symbols_off, imports_count, imports_fmt, symbols_fmt = struct.unpack('<IIIIIII', hdr)
sym_pool = dataoff + symbols_off
imp_base = dataoff + imports_off
ordinal_name = {}
STRIDE = 4  # empirical: (symbols_off - imports_off) == imports_count * 4
for i in range(imports_count):
    v = struct.unpack_from('<I', data, imp_base + i * STRIDE)[0]
    name_off = (v >> 9) & 0x7FFF
    # sym_pool is a FILE OFFSET; read directly (cstr expects VA)
    b = data[sym_pool + name_off: sym_pool + name_off + 250]
    z = b.find(b'\x00')
    nm = b[:z].decode('ascii', 'replace') if 0 < z < 250 else None
    ordinal_name[i] = nm
ok = sum(1 for v in ordinal_name.values() if v)
print(f'imports fmt={imports_fmt}: {ok}/{imports_count} resolved; first 10: {[ordinal_name.get(i) for i in range(10)]}')

# ---- auth stub map ----
def adrp_target(sva, w_idx=0):
    w = struct.unpack('<I', rv(sva + w_idx*4, 4))[0]
    if (w >> 24) & 0x1F != 0x10:
        return None, None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    rd = w & 0x1F
    return ((sva + w_idx*4) & ~0xFFF) + (imm << 12), rd

stub_cname = {}
STUBS_A, STUBS_SZ = 0x10034e1fc, 0x12f0
for sva in range(STUBS_A, STUBS_A + STUBS_SZ, 16):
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
print(f'stubs mapped: {len(stub_cname)}')
for t in (0x10034f01c, 0x10034ef0c, 0x10034f00c, 0x10034f04c, 0x10034ecec, 0x10034ecfc,
          0x10034ec8c, 0x10034ed4c, 0x10034efcc, 0x10034e3ac, 0x10034a880, 0x10034ef8c,
          0x10034f10c, 0x10034f07c, 0x10034e3dc, 0x10034e3cc, 0x10034e3ec, 0x10034e3bc,
          0x10034f02c, 0x10034f5c0, 0x100350c00, 0x1003512a0, 0x1003508a0, 0x100352420,
          0x100352380, 0x100351280, 0x100351780, 0x100351e00, 0x100350860, 0x100350320,
          0x1003515e0, 0x100350040, 0x100351580, 0x100350e80, 0x10034fdc0, 0x10034fac0):
    print(f'  {hex(t)}: {stub_cname.get(t, "?")}')

# ---- (2) __data statics ----
print('\n=== __data statics ===')
for a in range(0x1003FEE20, 0x1003FEE50, 8):
    q = struct.unpack('<Q', rv(a, 8))[0]
    k, v = dec(q)
    s = None
    if k == 'va' and rv(v, 32):
        # CFConstantString: [flags/isa, ptr, ?, length]
        qs = struct.unpack('<QQQQ', rv(v, 32))
        for cand in qs:
            k2, v2 = dec(cand)
            if k2 == 'va':
                s2 = cstr(v2, 300)
                if s2:
                    s = s2
                    break
    print(f'  {hex(a)}: raw={hex(q)} {k} {hex(v) if k=="va" else v} str={s!r}')
# byte/word statics
for a in (0x1003FEE38, 0x1003FEE40, 0x1003FEE44):
    b = rv(a, 4)
    print(f'  {hex(a)} bytes: {b.hex()}')

# ---- (3) annotate block 0x1002d792c .. 0x1002d7a50 ----
print('\n=== logMessage async block ===')
OBJC_SEL = {}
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

for sva in range(0x10034f500, 0x10034f500 + 0x3260, 4):
    ins = rv(sva, 4)
    if len(ins) == 4 and (struct.unpack('<I', ins)[0] >> 24) & 0x1F == 0x10:
        s = sel_of(sva)
        if s:
            OBJC_SEL[sva] = s

lines = []
fo = 0x1002d792c - 0x100000000
n = 0
for insn in md.disasm(data[fo:fo+0x140], 0x1002d792c):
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
    n += 1
    if n >= 80:
        break
for i, l in enumerate(lines):
    m = re.match(r'\s+(0x[0-9a-f]+): adrp\s+x(\d+), #0x([0-9a-f]+)', l)
    if m:
        pc = int(m.group(1), 16)
        page = int(m.group(3), 16)
        rd = m.group(2)
        for k2 in range(i+1, min(i+5, len(lines))):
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
