"""Fixed cfstring decode + DeviceType copyDeviceTreeInt impl + stub selectors
+ NSNumber-constant objects at 0x1003f9d90/0xda8."""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

P = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
d = open(P, 'rb').read()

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

sym_list = []
for i in range(nsyms):
    so = symoff + i*16
    n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from('<IBBhQ', d, so)
    if n_strx == 0 or stroff+n_strx >= len(d):
        continue
    end = d.find(b'\0', stroff+n_strx)
    nm = d[stroff+n_strx:end].decode(errors='replace')
    sym_list.append((nm, n_value))
sym_exact = {}
for nm, v in sym_list:
    sym_exact.setdefault(v, nm)

def va2off(va):
    for name, vmaddr, vmsize, fileoff, filesize in segs:
        if vmaddr <= va < vmaddr+vmsize:
            delta = va-vmaddr
            if delta < filesize:
                return fileoff+delta
    return None

def decode_ptr(p):
    return (p & 0xFFFFFFFFF) + 0x100000000

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

# 1. fixed cfstring decode
CFVAS = [0x1003eec88, 0x1003eece8, 0x1003eed68, 0x1003eed88, 0x1003eeda8,
         0x1003eedc8, 0x1003eede8, 0x1003eee08, 0x1003eee28, 0x1003eee48,
         0x1003eebc8, 0x1003eebe8, 0x1003ee008, 0x1003ed3e8, 0x1003edea8,
         0x1003edc08, 0x1003edc28, 0x1003edc48, 0x1003f0108, 0x1003f0128,
         0x1003edca8, 0x1003ed3e8, 0x1003ee3e8, 0x1003ee608]
print("== cfstring contents (fixed) ==")
for va in CFVAS:
    fo = va2off(va)
    if fo is None:
        print(f"  {hex(va)}: <unmapped>")
        continue
    isa, flags, ptr, ln = struct.unpack_from('<QQQQ', d, fo)
    real = decode_ptr(ptr)
    sfo = va2off(real)
    if sfo is None or not (0 < ln < 4000):
        # maybe not a cfstring — print raw
        print(f"  {hex(va)}: raw isa={hex(isa)} ptr={hex(ptr)} len={ln} <not cfstring>")
        continue
    s = d[sfo:sfo+ln].decode(errors='replace')
    print(f"  {hex(va)}: {s!r}")

# 2. objects at 0x1003f9d90 / 0x1003f9da8 (isEqualToNumber constants)
print("\n== constant objects ==")
for va in [0x1003f9d90, 0x1003f9da8, 0x1003f9d30, 0x1003f9d48, 0x1003f9d60, 0x1003f9d78]:
    fo = va2off(va)
    if fo is None:
        print(f"  {hex(va)}: unmapped"); continue
    q = struct.unpack_from('<QQQQ', d, fo)
    isa_real = decode_ptr(q[0]) if q[0] > 0x100000000 else q[0]
    isa_name = sym_exact.get(isa_real, '?')
    print(f"  {hex(va)}: q0={hex(q[0])}({isa_name}) q1={hex(q[1])} q2={hex(q[2])} q3={hex(q[3])}")

# 3. stub selector names (exact)
print("\n== stub/func symbols (exact) ==")
for t in [0x10034f16c, 0x10034f17c, 0x10034f18c, 0x10034f5c0, 0x10034fd20,
          0x10034fc80, 0x10034fde0, 0x1003526e0, 0x10034fac0, 0x10034fc80,
          0x10034fd00, 0x10034fd20, 0x1003507a0, 0x10034fdc0, 0x10034fea0,
          0x10034fe80, 0x10034fee0, 0x10000240c, 0x1000020e0, 0x100002480,
          0x1002d7aec, 0x1002d7bd0, 0x1002e1788, 0x100323940, 0x100321bf4,
          0x1002efdd8, 0x100005e44]:
    print(f"  {hex(t)} -> {sym_exact.get(t, nearest if (nearest:='?') else '?')}")

# 4. -[DeviceType copyDeviceTreeInt:key:] and :defaultValue:
for va, label in [(0x1002ec174, 'copyDeviceTreeInt:key:'),
                  (0x1002ec26c, 'copyDeviceTreeInt:key:defaultValue:'),
                  (0x1002ebf80, 'copyDeviceTreeProperty:key:')]:
    print(f"\n===== {label} @ {hex(va)} =====")
    fo = va2off(va)
    for insn in md.disasm(d[fo:fo+0xf0], va):
        print(f"  {hex(insn.address)}  {insn.mnemonic:8s} {insn.op_str}")
        if insn.mnemonic == 'ret' and insn.address > va + 0x20:
            break

# 5. who references cfstring 0x1003f5f68 (hactivationEnabled) — scan ALL adrp pages
print("\n== adrp to 0x1003f5000 page in __TEXT ==")
def adrp_target(ip, w):
    if (w & 0x9F000000) != 0x90000000:
        return None
    immlo = (w >> 29) & 0x3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    return (ip & ~0xFFF) + (imm << 12)
TEXT = [s for s in segs if s[0]=='__TEXT'][0]
region = d[TEXT[3]:TEXT[3]+TEXT[4]]
for o in range(0, len(region)-4, 4):
    w = struct.unpack_from('<I', region, o)[0]
    t = adrp_target(TEXT[1]+o, w)
    if t == 0x1003f5000:
        ip = TEXT[1]+o
        seq = [f"{i.mnemonic} {i.op_str}" for i in md.disasm(region[o:o+32], ip)]
        print(f"  {hex(ip)} :: " + " ; ".join(seq))
