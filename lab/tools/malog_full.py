"""Full MALog decode:
(1) LC_DYLD_CHAINED_FIXUPS -> ordinal->symbol name table
(2) __auth_stubs -> GOT slot -> C import names
(3) method-list name decode via pointer indirection (t = eoff+rel; qword(t) -> chained ptr -> cstring)
(4) disasm all 9 MALog methods with C-import/selref/cfstring/cstring annotation
(5) metaclass method list (ro+72) for getSharedInstance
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

def dec(v):
    if (v >> 62) & 1:
        return ('bind', v & 0xFFFFFFFF)
    return ('va', 0x100000000 + (v & 0xFFFFFFFF))

# ---- (1) chained fixups imports ----
ncmds = struct.unpack_from('<I', data, 16)[0]
off = 32
fix = None
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from('<II', data, off)
    if cmd == 0x80000034:
        fix = struct.unpack_from('<II', data, off+8)
    off += cmdsz
ordinal_name = {}
if fix:
    dataoff, datasize = fix
    hdr = data[dataoff:dataoff+28]
    ver, starts_off, imports_off, symbols_off, imports_count, imports_fmt, symbols_fmt = struct.unpack('<IIIIIII', hdr)
    print(f'fixups: imports_count={imports_count} fmt={imports_fmt} symfmt={symbols_fmt}')
    sym_pool = dataoff + symbols_off
    imp_base = dataoff + imports_off
    for i in range(imports_count):
        if imports_fmt == 1:  # dyld_chained_import_symbolic: u16 {lib:8, weak:1, name_off:15}
            v = struct.unpack_from('<H', data, imp_base + i*2)[0]
            name_off = v & 0x7FFF
        elif imports_fmt == 2:  # addend32: u32, then addend i32? actually struct {u16 sym; i32 addend}
            v = struct.unpack_from('<H', data, imp_base + i*6)[0]
            name_off = v & 0x7FFF
        else:
            v = struct.unpack_from('<I', data, imp_base + i*4)[0]
            name_off = v & 0x7FFFFFF
        nm = cstr(sym_pool + name_off, 200)
        ordinal_name[i] = nm
print(f'  resolved {len(ordinal_name)} import names; sample: {list(ordinal_name.items())[:5]}')

# ---- (2) auth stubs map ----
STUBS_A = 0x10034e1fc
STUBS_SZ = 0x12f0
stub_cname = {}
for sva in range(STUBS_A, STUBS_A + STUBS_SZ, 16):
    insns = list(md.disasm(rv(sva, 16), sva))
    if len(insns) < 3 or insns[0].mnemonic != 'adrp':
        continue
    w = struct.unpack('<I', rv(sva, 4))[0]
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    page = (sva & ~0xFFF) + (imm << 12)
    # add x17, x17, #imm
    w2 = struct.unpack('<I', rv(sva + 4, 4))[0]
    if (w2 & 0xFFC00000) != 0x91000000:
        continue
    imm12 = (w2 >> 10) & 0xFFF
    if (w2 >> 22) & 1:
        imm12 <<= 12
    slot = page + imm12
    q = struct.unpack('<Q', rv(slot, 8))[0]
    k, v = dec(q)
    if k == 'bind':
        stub_cname[sva] = ordinal_name.get(v, f'#{v}')
print(f'  auth stubs mapped: {len(stub_cname)}; e.g. 0x10034f01c={stub_cname.get(0x10034f01c)}, 0x10034ef0c={stub_cname.get(0x10034ef0c)}, 0x10034f00c={stub_cname.get(0x10034f00c)}, 0x10034f04c={stub_cname.get(0x10034f04c)}')

# ---- (3) method names via indirection ----
print('\n=== MALog method names ===')
methods = 0x100352bd8
entsize_flags, count = struct.unpack('<II', rv(methods, 8))
imps = []
for i in range(count):
    eoff = methods + 8 + i * 12
    a, b, c = struct.unpack('<iii', rv(eoff, 12))
    name = None
    # direct: eoff+a in methname?
    t1 = eoff + a
    if 0x1003c3581 <= t1 < 0x1003c7605:
        name = cstr(t1)
    if not name:
        # indirection: qword at t1
        if rv(t1, 8):
            q = struct.unpack('<Q', rv(t1, 8))[0]
            k, v = dec(q)
            if k == 'va':
                s = cstr(v)
                if s and 0x1003c3581 <= v < 0x1003c7605:
                    name = s
    imp = eoff + 8 + c
    imps.append((name, imp))
    print(f'  [{i}] name={name!r} imp={hex(imp)}')

# ---- (4) disasm methods ----
SELREFS = {}  # build from objc stubs used
def selref_of_stub(sva):
    insns = list(md.disasm(rv(sva, 28), sva))
    if len(insns) >= 2 and insns[0].mnemonic == 'adrp' and insns[1].mnemonic == 'ldr':
        w = struct.unpack('<I', rv(sva, 4))[0]
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= (1 << 21)
        page = (sva & ~0xFFF) + (imm << 12)
        w2 = struct.unpack('<I', rv(sva + 4, 4))[0]
        # ldr x1, [x1, #imm] -> unsigned offset 12-bit scaled by 8
        if (w2 & 0xFFC00000) == 0xF9400000:
            off12 = ((w2 >> 10) & 0xFFF) << 3
            selref = page + off12
            q = struct.unpack('<Q', rv(selref, 8))[0]
            k, v = dec(q)
            if k == 'va':
                return cstr(v)
    return None

# objc stub range
OBJC_STUBS = 0x10034f500
OBJC_STUBS_SZ = 0x3260
objc_stub_sel = {}
for sva in range(OBJC_STUBS, OBJC_STUBS + OBJC_STUBS_SZ, 4):
    # cheap: only starts of stubs (adrp at 4-aligned, check first insn)
    ins = rv(sva, 4)
    if len(ins) < 4:
        break
    w = struct.unpack('<I', ins)[0]
    if (w >> 24) & 0x1F == 0x10:  # adrp
        s = selref_of_stub(sva)
        if s:
            objc_stub_sel[sva] = s
print(f'\nobjc stubs with selectors: {len(objc_stub_sel)}')

def cfstr_at(va):
    fo = va - 0x100000000
    if not (0 <= fo < len(data) - 32):
        return None
    for q in struct.unpack_from('<QQQQ', data, fo):
        k, v = dec(q)
        if k == 'va':
            s = cstr(v, 300)
            if s:
                return s
    return None

import re
def annotate(imp, span=0x500, limit=140):
    lines = []
    fo = imp - 0x100000000
    n = 0
    for insn in md.disasm(data[fo:fo+span], imp):
        line = f'  {hex(insn.address)}: {insn.mnemonic:8s} {insn.op_str}'
        if insn.mnemonic in ('bl', 'b', 'cbz', 'cbnz', 'tbz', 'tbnz') or insn.mnemonic.startswith('b.'):
            if '#' in insn.op_str:
                try:
                    t = int(insn.op_str.rsplit('#', 1)[1], 0)
                    nm = stub_cname.get(t) or objc_stub_sel.get(t)
                    line += f'  ; -> {hex(t)} {nm or ""}'
                except ValueError:
                    pass
        lines.append(line)
        n += 1
        if n >= limit:
            lines.append('  ...')
            break
    # annotate adrp+add -> cfstring/cstring, adrp+ldr -> selref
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
                    s = cfstr_at(t) or cstr(t, 200)
                    if s:
                        lines[k2] += f'  ; {s!r}'
                    break
                m3 = re.match(rf'\s+(0x[0-9a-f]+): ldr\s+x{rd}, \[x{rd}, #0x([0-9a-f]+)\]', lines[k2])
                if m3:
                    t = page + int(m3.group(2), 16)
                    q = struct.unpack('<Q', rv(t, 8))[0] if rv(t, 8) else 0
                    k3, v = dec(q)
                    if k3 == 'va':
                        s = cstr(v, 120)
                        if s:
                            lines[k2] += f'  ; sel={s!r}'
                    break
    return lines

for name, imp in imps:
    print(f'\n=== method {name!r} @ {hex(imp)} ===')
    print('\n'.join(annotate(imp)))

# ---- (5) metaclass methods ----
print('\n=== ro+72 baseClassMethods ===')
ro = 0x1003fc0b8
q72 = struct.unpack('<Q', rv(ro + 72, 8))[0]
k, v = dec(q72)
print(f'  raw={hex(q72)} -> {k} {hex(v)}')
if k == 'va' and rv(v, 8):
    e, cnt = struct.unpack('<II', rv(v, 8))
    print(f'  class method list entsize={e&0xffff} flags={hex(e>>16)} count={cnt}')
    for i in range(cnt):
        eoff = v + 8 + i * (e & 0xffff)
        a, b, c = struct.unpack('<iii', rv(eoff, 12))
        t1 = eoff + a
        nm = None
        if 0x1003c3581 <= t1 < 0x1003c7605:
            nm = cstr(t1)
        if not nm and rv(t1, 8):
            q = struct.unpack('<Q', rv(t1, 8))[0]
            k3, v3 = dec(q)
            if k3 == 'va':
                s = cstr(v3)
                if s:
                    nm = s
        print(f'    [{i}] {nm!r} imp={hex(eoff + 8 + c)}')
