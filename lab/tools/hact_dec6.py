"""Trace DeviceType._should_hactivation: setter xrefs, DeviceType methods,
widen log-string / hactivationEnabled xref window."""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

P = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
d = open(P, 'rb').read()

ncmds, = struct.unpack_from('<I', d, 16)
segs = []
symoff = nsyms = stroff = strsize = None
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

syms = []
for i in range(nsyms):
    so = symoff + i*16
    n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from('<IBBhQ', d, so)
    if n_strx == 0 or stroff+n_strx >= len(d):
        continue
    end = d.find(b'\0', stroff+n_strx)
    nm = d[stroff+n_strx:end].decode(errors='replace')
    syms.append((nm, n_value))

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

def va2off(va):
    for name, vmaddr, vmsize, fileoff, filesize in segs:
        if vmaddr <= va < vmaddr+vmsize:
            delta = va - vmaddr
            if delta < filesize:
                return fileoff+delta
    return None

def disasm(va, size, label):
    fo = va2off(va)
    print(f"\n===== {label} @ {hex(va)} =====")
    for insn in md.disasm(d[fo:fo+size], va):
        print(f"  {hex(insn.address)}  {insn.mnemonic:8s} {insn.op_str}")

# 1. all DeviceType methods
print("== DeviceType symbols ==")
for nm, va in sorted(syms, key=lambda x: x[1]):
    if 'DeviceType' in nm:
        print(f"  {nm} @ {hex(va)}")

# 2. disasm should_hactivate (expect: return ivar)
disasm(0x1002ec4d0, 0x60, "-[DeviceType should_hactivate]")

# 3. ivar offset global @ 0x1003fea58 — find code loading it
#    pattern: adrp xN, #0x1003fe000 ; ldr xN, [xN, #0xa58]
IVAR_G = 0x1003fea58
print("\n== code loading ivar-offset global 0x1003fea58 ==")
def adrp_target(ip, w):
    if (w & 0x9F000000) != 0x90000000:
        return None
    immlo = (w >> 29) & 0x3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    return (ip & ~0xFFF) + (imm << 12)

text = segs[1]  # __TEXT
region = d[text[3]:text[3]+text[4]]
hits = []
for o in range(0, len(region)-16, 4):
    w = struct.unpack_from('<I', region, o)[0]
    t = adrp_target(text[1]+o, w)
    if t == (IVAR_G & ~0xFFF):
        # next ldr with imm matching
        for k in range(1, 5):
            w2 = struct.unpack_from('<I', region, o+4*k)[0]
            # LDR (immediate) 64-bit unsigned offset: 1111100101 imm12 Rn Rt
            if (w2 & 0xFFC00000) == 0xF9400000:
                ea = t + (((w2 >> 10) & 0xFFF) << 3)
                if ea == IVAR_G:
                    hits.append(text[1]+o)
                    break
print(f"  {len(hits)} hits")
for ip in hits:
    fo = va2off(ip)
    seq = []
    for insn in md.disasm(d[fo:fo+64], ip):
        seq.append(f"{insn.mnemonic} {insn.op_str}")
    print(f"  {hex(ip)} :: " + " ; ".join(seq[:10]))

# 4. widen xrefs: log string + hactivationEnabled (window 24)
for target, label in [(0x1003b8b8f, 'short-circuit-log'), (0x1003becf1, 'hactivationEnabled-key')]:
    print(f"\n== wide xrefs to {label} {hex(target)} ==")
    found = []
    for o in range(0, len(region)-100, 4):
        w = struct.unpack_from('<I', region, o)[0]
        t = adrp_target(text[1]+o, w)
        if t is None or t != (target & ~0xFFF):
            continue
        for k in range(1, 25):
            o2 = o+4*k
            if o2+4 > len(region):
                break
            w2 = struct.unpack_from('<I', region, o2)[0]
            if (w2 & 0xFFC00000) == 0x91000000:
                ea = t + ((w2 >> 10) & 0xFFF)
                if ea == target:
                    found.append(text[1]+o)
                    break
    print(f"  {len(found)} hits")
    for ip in found:
        fo = va2off(ip)
        seq = []
        for insn in md.disasm(d[fo:fo+72], ip):
            seq.append(f"{insn.mnemonic} {insn.op_str}")
        print(f"  {hex(ip)} :: " + " ; ".join(seq[:12]))

# 5. who calls -[DeviceType should_hactivate] directly (BL 0x1002ec4d0)
print("\n== BL callers of -[DeviceType should_hactivate] (0x1002ec4d0) ==")
TARGET = 0x1002ec4d0
callers = []
for o in range(0, len(region)-4, 4):
    w = struct.unpack_from('<I', region, o)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm26 = w & 0x03FFFFFF
        if imm26 & 0x02000000:
            imm26 -= 0x04000000
        if text[1]+o+(imm26<<2) == TARGET:
            callers.append(text[1]+o)
print(f"  {len(callers)}: {[hex(c) for c in callers]}")
