"""Search mad binary for log-path-like cstrings (mobileactivationd.log, Logs/, .log)
and decode helper 0x1002d7aec in full (sink identification)."""
import struct, re
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

MAD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'

with open(MAD, 'rb') as f:
    data = f.read()

# ---- (1) log-path-like cstrings ----
print('=== cstrings containing log-ish paths ===')
for m in re.finditer(rb'[\x20-\x7e]{8,200}', data):
    s = m.group().decode()
    low = s.lower()
    if ('.log' in low or '/logs/' in low) and ('/' in s):
        va = 0x100000000 + m.start()
        # only in likely cstring regions (skip code)
        if 0x100350000 <= va <= 0x1003f0000 or 0x100000000 <= va <= 0x100010000:
            print(f'  {hex(va)}: {s!r}')

# ---- (2) helper 0x1002d7aec full disasm ----
print('\n=== helper 0x1002d7aec ===')
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
start = 0x1002d7aec
fo = start - 0x100000000

def resolve_adrp_add(va, window=6):
    f2 = va - 0x100000000
    w = struct.unpack_from('<I', data, f2)[0]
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
        w2 = struct.unpack_from('<I', data, f2 + 4*k)[0]
        if (w2 & 0xFFC00000) == 0x91000000 and ((w2 >> 5) & 0x1F) == rd:
            imm12 = (w2 >> 10) & 0xFFF
            if (w2 >> 22) & 1:
                imm12 <<= 12
            return page + imm12
        if (w2 & 0xFC000000) in (0x94000000, 0x14000000):
            break
    return None

def cstr(va, n=120):
    f2 = va - 0x100000000
    if not (0 <= f2 < len(data)):
        return None
    e = data.find(b'\x00', f2)
    if 0 < e - f2 < n:
        seg = data[f2:e]
        if all(32 <= c < 127 for c in seg):
            return seg.decode()
    return None

def cfstr(va):
    f2 = va - 0x100000000
    if not (0 <= f2 < len(data) - 32):
        return None
    for q in struct.unpack_from('<QQQQ', data, f2):
        if (q >> 48) == 0x0010:
            cfo = q & 0x0000FFFFFFFFFFFF
            s = cstr(cfo, 300)
            if s:
                return s
    return None

# find function end: next pacibsp after start
end = None
for i in range(fo + 4, fo + 0x1200, 4):
    w = struct.unpack_from('<I', data, i)[0]
    if w == 0xd503237f:
        end = 0x100000000 + i
        break
if not end:
    end = start + 0x1000
print(f'func span: {hex(start)} .. {hex(end)} ({end-start} bytes)')

cnt = 0
for insn in md.disasm(data[fo:fo+(end-start)], start):
    line = f'  {hex(insn.address)}: {insn.mnemonic:8s} {insn.op_str}'
    if insn.mnemonic in ('adrp', 'add'):
        t = resolve_adrp_add(insn.address)
        if t:
            s = cfstr(t) or cstr(t)
            if s:
                line += f'  ; {s!r}'
            else:
                line += f'  ; {hex(t)}'
    if insn.mnemonic in ('bl', 'b') and '#' in insn.op_str:
        line += f'  ; -> {insn.op_str.rsplit("#",1)[1]}'
    print(line)
    cnt += 1
    if cnt >= 140:
        print('  ... (truncated)')
        break
