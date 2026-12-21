"""For each toSyslog=1 (and control toSyslog=0) maLog call site: extract the
message string (adrp+add cstring / cfstring / statics) and search the 69MB
realtime log for it -> proves which messages mirror to syslog."""
import struct, pathlib, re
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

data = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd').read_bytes()
log_path = pathlib.Path(r'C:\3uTools\RealtimeLog\iPhone.log')
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

def rv(va, n):
    fo = va - 0x100000000
    if fo < 0 or fo + n > len(data):
        return b''
    return data[fo:fo+n]

def cstr(va, n=300):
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

SITES_1 = [0x1002fcaa8, 0x1002fcb54, 0x1002fcbac, 0x10032a6a4, 0x10032a974,
           0x10032ac34, 0x10032be08, 0x10032cb7c, 0x10032cf50, 0x10032e468,
           0x10032e770, 0x10032ebd4, 0x10032f3c4, 0x10032fdb0, 0x10033077c,
           0x100330dcc, 0x1003322cc, 0x100335100, 0x1003357cc, 0x100335cec,
           0x1003373ac]
SITES_0 = [0x1002f4100, 0x1002f4338, 0x1002f44b4, 0x10033b560, 0x1002e1a40,
           0x1002ed100, 0x1002f2ba4]

def extract_msgs(site, back=0x90):
    fo = site - back - 0x100000000
    msgs = []
    for insn in md.disasm(data[fo:fo + back + 0x10], site - back):
        if insn.mnemonic == 'adrp':
            w = struct.unpack('<I', rv(insn.address, 4))[0]
            immlo = (w >> 29) & 3
            immhi = (w >> 5) & 0x7FFFF
            imm = (immhi << 2) | immlo
            if imm & (1 << 20):
                imm -= (1 << 21)
            page = (insn.address & ~0xFFF) + (imm << 12)
            rd = w & 0x1F
            # look ahead 4 insns for add/ldr
            insns = list(md.disasm(rv(insn.address + 4, 16), insn.address + 4))
            for ins2 in insns[:4]:
                if ins2.mnemonic == 'add' and ins2.op_str.startswith(f'x{rd}, x{rd}, #'):
                    t = page + int(ins2.op_str.split('#')[1], 0)
                    s = cfstr_at(t) or cstr(t, 300)
                    if s and len(s) > 3:
                        msgs.append(s)
                    break
                if ins2.mnemonic == 'ldr' and ins2.op_str.startswith(f'x{rd}, [x{rd}, #'):
                    t = page + int(ins2.op_str.split('#')[1].rstrip(']'), 0)
                    if rv(t, 8):
                        q = struct.unpack('<Q', rv(t, 8))[0]
                        k, v = dec(q)
                        if k == 'va':
                            s = cstr(v, 300)
                            if s and len(s) > 3:
                                msgs.append(s)
                    break
                if ins2.mnemonic == 'ldr' and ins2.op_str.startswith(f'x{rd}, [x{rd}]'):
                    break
    # dedupe preserve order
    seen = set()
    out = []
    for m in msgs:
        if m not in seen:
            seen.add(m)
            out.append(m)
    return out

print('=== toSyslog=1 sites ===')
needles = {}
for s in SITES_1:
    ms = extract_msgs(s)
    print(f'  {hex(s)}: {ms[:3]}')
    for m in ms:
        needles.setdefault(m, ('1', s))

print('\n=== toSyslog=0 controls ===')
for s in SITES_0:
    ms = extract_msgs(s)
    print(f'  {hex(s)}: {ms[:3]}')
    for m in ms:
        needles.setdefault(m, ('0', s))

# search the realtime log for each message (use a stable prefix before any %)
print('\n=== log search ===')
def stable_prefix(m):
    # cut at first format specifier or double space pattern
    m2 = re.split(r'%[@dsxp0-9.\-# ]*', m)[0]
    m2 = m2.split(': ')[0] if len(m2) > 30 else m2
    return m2[:60].strip()

search = {}
for m, meta in needles.items():
    p = stable_prefix(m)
    if len(p) >= 12:
        search[p] = meta

hits = {k: 0 for k in search}
first_hit = {}
with open(log_path, 'r', encoding='utf-8', errors='replace') as f:
    for line in f:
        for p in search:
            if p in line:
                hits[p] += 1
                if p not in first_hit:
                    first_hit[p] = line.rstrip()[:220]

for p, meta in search.items():
    tag = 'SYSLG-HIT' if hits[p] else 'absent'
    print(f'  [{meta[0]}] {hits[p]:4d} {tag} :: {p!r}')
    if p in first_hit:
        print(f'        e.g. {first_hit[p]}')
