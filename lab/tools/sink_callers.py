"""Find every caller of MALog logMessage:toSyslog: (objc stub) and of the
maLog helper 0x1002d7aec; report the w1 (toSyslog) argument at each site."""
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
        return ('bind', v & 0xFFFF)
    return ('va', 0x100000000 + (v & 0xFFFFFFFF))

def adrp_target(sva):
    w = struct.unpack('<I', rv(sva, 4))[0]
    if (w >> 24) & 0x1F != 0x10:
        return None, None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    return (sva & ~0xFFF) + (imm << 12), w & 0x1F

# objc stub -> selector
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

target_stubs = {}
for sva in range(0x10034f500, 0x10034f500 + 0x3260, 4):
    ins = rv(sva, 4)
    if len(ins) == 4 and (struct.unpack('<I', ins)[0] >> 24) & 0x1F == 0x10:
        s = sel_of(sva)
        if s in ('logMessage:toSyslog:', 'logMessage:'):
            target_stubs[sva] = s
print('target objc stubs:', {hex(k): v for k, v in target_stubs.items()})

HELPER = 0x1002d7aec
TEXT_A, TEXT_Z = 0x100001780, 0x10034e1fc

def scan_bl_to(dst):
    hits = []
    fo_a = TEXT_A - 0x100000000
    fo_z = TEXT_Z - 0x100000000
    chunk = data[fo_a:fo_z]
    for i in range(0, len(chunk) - 3, 4):
        w = struct.unpack_from('<I', chunk, i)[0]
        if (w & 0xFC000000) != 0x94000000:
            continue
        imm26 = w & 0x03FFFFFF
        if imm26 & 0x02000000:
            imm26 -= 0x04000000
        pc = TEXT_A + i
        if pc + imm26 * 4 == dst:
            hits.append(pc)
    return hits

def w1_at(pc, back=10):
    """scan back from pc for the nearest mov w1, #imm / movn w1 / mov w1, wN"""
    fo = pc - 0x100000000 - back * 4
    insns = list(md.disasm(data[fo:fo + (back + 1) * 4], pc - back * 4))
    result = None
    for insn in insns:
        if insn.address >= pc:
            break
        if insn.mnemonic == 'mov' and insn.op_str.startswith('w1, #'):
            try:
                result = ('imm', int(insn.op_str.split('#')[1], 0))
            except ValueError:
                result = ('?', insn.op_str)
        elif insn.mnemonic == 'mov' and insn.op_str.startswith('w1, w'):
            result = ('reg', insn.op_str.split(', ')[1])
        elif insn.mnemonic in ('movk',) and insn.op_str.startswith('w1,'):
            result = ('movk', insn.op_str)
    return result

for stub, sel in target_stubs.items():
    hits = scan_bl_to(stub)
    print(f'\n=== bl -> {sel} stub {hex(stub)}: {len(hits)} sites ===')
    for pc in hits:
        print(f'  {hex(pc)}: w1 = {w1_at(pc)}')

hits = scan_bl_to(HELPER)
print(f'\n=== bl -> maLog helper {hex(HELPER)}: {len(hits)} sites ===')
from collections import Counter
c = Counter()
for pc in hits:
    r = w1_at(pc)
    c[str(r)] += 1
    print(f'  {hex(pc)}: w1 = {r}')
print('summary:', dict(c))
