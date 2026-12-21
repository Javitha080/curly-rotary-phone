"""Identify mad's logger class (classlist[0]) and decode
-[<cls> logMessage:toSyslog:] implementation: where does output go?
Also: helper import names from ma_symtab.txt; class name from ro."""
import struct, pathlib, re
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

data = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd').read_bytes()
SYM = pathlib.Path(r'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\ma_symtab.txt')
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
    """chained ptr -> ('bind', ordinal) | ('va', VA)"""
    bit62 = (v >> 62) & 1
    low32 = v & 0xFFFFFFFF
    if bit62:
        return ('bind', low32)
    return ('va', 0x100000000 + low32)

# ---- imports from ma_symtab.txt ----
imports = {}
if SYM.exists():
    for line in SYM.read_text(encoding='utf-8', errors='replace').splitlines():
        parts = line.split()
        if len(parts) >= 2:
            try:
                imports[int(parts[0], 16)] = parts[1]
            except ValueError:
                pass

print('=== helper imports (ma_symtab) ===')
for va in (0x10034f01c, 0x10034ef0c, 0x100350c00, 0x10034f00c, 0x10034f04c,
           0x100352420, 0x1003508a0, 0x1003512a0):
    print(f'  {hex(va)}: {imports.get(va, "?")}')

# ---- class name ----
name = cstr(0x1003c854c)
print(f'\n=== classlist[0] name: {name!r} ===')

# ---- class_ro parse ----
ro = 0x1003fc0b8
q = struct.unpack('<QQQQQQQQ', rv(ro, 64))
flags, istart = struct.unpack('<II', rv(ro, 8))
isz, res = struct.unpack('<II', rv(ro + 8, 8))
ivarlayout = dec(q[2])[1]
nm = dec(q[3])[1]
methods = dec(q[4])[1]
print(f'  flags={hex(flags)} instanceStart={istart} instanceSize={isz}')
print(f'  ivarLayout={hex(ivarlayout)} name={hex(nm)} ({cstr(nm)!r})')
print(f'  baseMethods={hex(methods)}')

# ---- method list parse (relative) ----
ml = rv(methods, 8)
if len(ml) == 8:
    entsize_flags, count = struct.unpack('<II', ml)
    entsize = entsize_flags & 0xFFFF
    print(f'  method list: entsize={entsize} flags={hex(entsize_flags>>16)} count={count}')
    found = []
    for i in range(count):
        eoff = methods + 8 + i * entsize
        rel_name, rel_types, rel_imp = struct.unpack('<iii', rv(eoff, 12))
        nva = eoff + rel_name
        imp = eoff + 8 + rel_imp
        n = cstr(nva, 120)
        found.append((n, imp, eoff))
    for n, imp, eoff in found:
        mark = '   <<<<<' if n == 'logMessage:toSyslog:' else ''
        print(f'    {n!r} imp={hex(imp)}{mark}')

    # disasm logMessage:toSyslog:
    target = [f for f in found if f[0] == 'logMessage:toSyslog:']
    if target:
        imp = target[0][1]
        print(f'\n=== -[{name} logMessage:toSyslog:] @ {hex(imp)} ===')
        # find function end: next pacibsp/retab... just dump 0x300 bytes
        fo = imp - 0x100000000
        lines = []
        n = 0
        for insn in md.disasm(data[fo:fo+0x400], imp):
            line = f'  {hex(insn.address)}: {insn.mnemonic:8s} {insn.op_str}'
            if insn.mnemonic in ('adrp', 'add') :
                # annotate adrp+add chains
                pass
            if insn.mnemonic in ('bl', 'b', 'cbz', 'cbnz', 'tbz', 'tbnz') or insn.mnemonic.startswith('b.'):
                if '#' in insn.op_str:
                    try:
                        t = int(insn.op_str.rsplit('#', 1)[1], 0)
                        nm2 = imports.get(t)
                        line += f'  ; -> {hex(t)} {nm2 or ""}'
                    except ValueError:
                        pass
            lines.append(line)
            n += 1
            if n >= 90:
                lines.append('  ...')
                break
        # annotate adrp+add cstring refs
        out = []
        for i, l in enumerate(lines):
            m = re.match(r'\s+(0x[0-9a-f]+): adrp\s+x(\d+), #0x([0-9a-f]+)', l)
            if m:
                pc = int(m.group(1), 16)
                page = int(m.group(3), 16)
                rd = m.group(2)
                # look ahead for add
                for k in range(i+1, min(i+5, len(lines))):
                    m2 = re.match(rf'\s+(0x[0-9a-f]+): add\s+x{rd}, x{rd}, #0x([0-9a-f]+)', lines[k])
                    if m2:
                        t = page + int(m2.group(2), 16)
                        s = cstr(t, 200)
                        if s:
                            lines[k] += f'  ; {s!r}'
                        break
            out.append(l)
        print('\n'.join(out))
