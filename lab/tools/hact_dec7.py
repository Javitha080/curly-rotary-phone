"""DeviceType init (who sets _should_hactivate @ +0x15), wide string xrefs,
chained-fixup cfstring decode, lockdownd hactivation strings."""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

MA = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
LD = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd"

def load(p):
    d = open(p, 'rb').read()
    ncmds, = struct.unpack_from('<I', d, 16)
    segs = []
    symoff = nsyms = stroff = None
    off = 32
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from('<II', d, off)
        if cmd == 0x19:
            name = d[off+8:off+24].split(b'\0')[0].decode()
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from('<QQQQ', d, off+24)
            segs.append((name, vmaddr, vmsize, fileoff, filesize))
        elif cmd == 0x2:
            symoff, nsyms, stroff, strsize = struct.unpack_from('<IIII', d, off+8)
        off += cmdsize
    return d, segs

def va2off(segs, va):
    for name, vmaddr, vmsize, fileoff, filesize in segs:
        if vmaddr <= va < vmaddr+vmsize:
            delta = va-vmaddr
            if delta < filesize:
                return fileoff+delta
    return None

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

# ---------- mobileactivationd ----------
d, segs = load(MA)
TEXT = [s for s in segs if s[0]=='__TEXT'][0]
region = d[TEXT[3]:TEXT[3]+TEXT[4]]

def adrp_target(ip, w):
    if (w & 0x9F000000) != 0x90000000:
        return None
    immlo = (w >> 29) & 0x3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    return (ip & ~0xFFF) + (imm << 12)

# 1. -[DeviceType init]
print("===== -[DeviceType init] @ 0x1002eb6c8 =====")
fo = va2off(segs, 0x1002eb6c8)
for insn in md.disasm(d[fo:fo+0x340], 0x1002eb6c8):
    print(f"  {hex(insn.address)}  {insn.mnemonic:8s} {insn.op_str}")

# 2. wide adrp+add (window 64)
for target, label in [(0x1003b8b8f, 'short-circuit-log'), (0x1003becf1, 'hactivationEnabled')]:
    print(f"\n== wide(window64) adrp+add xrefs to {label} {hex(target)} ==")
    found = []
    for o in range(0, len(region)-260, 4):
        w = struct.unpack_from('<I', region, o)[0]
        t = adrp_target(TEXT[1]+o, w)
        if t is None or t != (target & ~0xFFF):
            continue
        for k in range(1, 64):
            o2 = o+4*k
            if o2+4 > len(region):
                break
            w2 = struct.unpack_from('<I', region, o2)[0]
            if (w2 & 0xFFC00000) == 0x91000000:
                ea = t + ((w2 >> 10) & 0xFFF)
                if ea == target:
                    found.append(TEXT[1]+o)
                    break
    print(f"  {len(found)} hits: {[hex(x) for x in found]}")
    for ip in found:
        fo = va2off(segs, ip)
        seq = [f"{i.mnemonic} {i.op_str}" for i in md.disasm(d[fo:fo+80], ip)]
        print(f"    {hex(ip)} :: " + " ; ".join(seq[:14]))

# 3. cfstring scan with chained-fixup decode
#    record: {isa(8), flags(8), cstr_ptr(8), len(8)} — cstr_ptr may be encoded:
#    decode: low36 bits + slide 0x100000000 (dyld chained ptr64 rebase)
TARGETS = {0x1003b8b8f: 'short-circuit-log', 0x1003becf1: 'hactivationEnabled'}
print("\n== cfstring objects (fixup-decoded) ==")
for name, vmaddr, vmsize, fileoff, filesize in segs:
    if name not in ('__DATA_CONST', '__DATA'):
        continue
    region2 = d[fileoff:fileoff+filesize]
    for o in range(0, len(region2)-32, 8):
        ptr = struct.unpack_from('<Q', region2, o+16)[0]
        ln = struct.unpack_from('<Q', region2, o+24)[0]
        # raw match
        cand = [ptr]
        # chained decode: low 36 bits + base
        cand.append((ptr & 0xFFFFFFFFF) + 0x100000000)
        for c in cand:
            if c in TARGETS and 0 < ln < 4000:
                print(f"  {name}+{hex(o)} (va {hex(vmaddr+o)}) -> {hex(c)} [{TARGETS[c]}] len={ln}")

# 4. 'allow-hactivation' in mobileactivationd?
b = d.find(b'allow-hactivation')
print(f"\n'allow-hactivation' in mobileactivationd: {'FOUND @file '+hex(b) if b>=0 else 'absent'}")

# ---------- lockdownd ----------
d2, segs2 = load(LD)
print("\n== lockdownd hactivation strings (content) ==")
for va in [0x1000a3a9b, 0x1000a3aaa, 0x1000a2b49, 0x1000a3af4]:
    fo = va2off(segs2, va)
    s = d2[fo-40:fo+80].split(b'\0')
    ctx = [x.decode(errors='replace') for x in s if len(x) > 3]
    print(f"  {hex(va)}: {ctx}")
# wide xrefs in lockdownd for these
TEXT2 = [s for s in segs2 if s[0]=='__TEXT'][0]
region3 = d2[TEXT2[3]:TEXT2[3]+TEXT2[4]]
for target in [0x1000a3a9b, 0x1000a3aaa, 0x1000a2b49, 0x1000a3af4]:
    found = []
    for o in range(0, len(region3)-260, 4):
        w = struct.unpack_from('<I', region3, o)[0]
        t = adrp_target(TEXT2[1]+o, w)
        if t is None or t != (target & ~0xFFF):
            continue
        for k in range(1, 64):
            o2 = o+4*k
            if o2+4 > len(region3):
                break
            w2 = struct.unpack_from('<I', region3, o2)[0]
            if (w2 & 0xFFC00000) == 0x91000000:
                ea = t + ((w2 >> 10) & 0xFFF)
                if ea == target:
                    found.append(TEXT2[1]+o)
                    break
    print(f"  xrefs {hex(target)}: {[hex(x) for x in found]}")
    for ip in found[:3]:
        fo = va2off(segs2, ip)
        seq = [f"{i.mnemonic} {i.op_str}" for i in md.disasm(d2[fo:fo+72], ip)]
        print(f"    {hex(ip)} :: " + " ; ".join(seq[:12]))
