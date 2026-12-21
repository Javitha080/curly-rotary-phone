"""Decode DeviceType init's _should_hactivation decision: stub symbols,
cfstring contents, decision block, and the state-handler symbol."""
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

syms = {}   # va -> name (nearest exact)
sym_list = []
for i in range(nsyms):
    so = symoff + i*16
    n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from('<IBBhQ', d, so)
    if n_strx == 0 or stroff+n_strx >= len(d):
        continue
    end = d.find(b'\0', stroff+n_strx)
    nm = d[stroff+n_strx:end].decode(errors='replace')
    sym_list.append((nm, n_value))
    syms.setdefault(n_value, nm)

def nearest_sym(va):
    best = None
    for nm, v in sym_list:
        if v <= va and (best is None or v > best[1]):
            best = (nm, v)
    if best and va - best[1] < 0x4000:
        return f"{best[1]:+#x} {best[0]}"
    return '?'

def va2off(va):
    for name, vmaddr, vmsize, fileoff, filesize in segs:
        if vmaddr <= va < vmaddr+vmsize:
            delta = va-vmaddr
            if delta < filesize:
                return fileoff+delta
    return None

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

# 1. stub symbols used in DeviceType init
print("== call targets in init decision region ==")
for t in [0x10034fea0, 0x10034fe80, 0x1003523a0, 0x10034fdc0, 0x100350940,
          0x1003507a0, 0x100350e80, 0x100350960, 0x10034fee0, 0x100350e80,
          0x1002d7aec, 0x1002d7bd0, 0x1002e1788, 0x1002f401c, 0x1002ec654,
          0x1003521a0, 0x1003521c0, 0x10034f04c, 0x10034f00c, 0x10034fdc0]:
    print(f"  {hex(t)} -> {nearest_sym(t)}")

# 2. decode cfstrings at key VAs
CFVAS = [0x1003eec88, 0x1003eece8, 0x1003eed68, 0x1003eed88, 0x1003eeda8,
         0x1003eedc8, 0x1003eede8, 0x1003eee08, 0x1003f9d30, 0x1003f9d48,
         0x1003f9d60, 0x1003f9d78, 0x1003f9d90, 0x1003ed3e8, 0x1003eebe8,
         0x1003edea8, 0x1003edc08, 0x1003edc28, 0x1003edc48, 0x1003f0128,
         0x1003f0108, 0x1003ee008]
print("\n== cfstring contents ==")
for va in CFVAS:
    fo = va2off(va)
    if fo is None:
        print(f"  {hex(va)}: <not mapped>")
        continue
    isa, flags, ptr, ln = struct.unpack_from('<QQQQ', d, fo)
    # fixup decode
    real = ptr if ptr > 0x100000000 else (ptr & 0xFFFFFFFFF) + 0x100000000
    sfo = va2off(real)
    if sfo is None or ln > 4000:
        print(f"  {hex(va)}: ptr={hex(ptr)} len={ln} <undecodable>")
        continue
    s = d[sfo:sfo+ln].decode(errors='replace')
    print(f"  {hex(va)}: {s!r}")

# 3. decision block: 0x1002ebbb0 .. 0x1002ebd60
print("\n===== _should_hactivation decision (0x1002ebbb0..0x1002ebd60) =====")
fo = va2off(0x1002ebbb0)
for insn in md.disasm(d[fo:fo+0x1b0], 0x1002ebbb0):
    print(f"  {hex(insn.address)}  {insn.mnemonic:8s} {insn.op_str}")

# 4. symbol for state handler 0x1002f401c
print(f"\nstate-handler 0x1002f401c -> {nearest_sym(0x1002f401c)}")
print(f"xref site fn 0x1002f401c callers:")
region = d[0:3997696]
for o in range(0, len(region)-4, 4):
    w = struct.unpack_from('<I', region, o)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm26 = w & 0x03FFFFFF
        if imm26 & 0x02000000:
            imm26 -= 0x04000000
        if 0x100000000 + o + (imm26<<2) == 0x1002f401c:
            print(f"  caller {hex(0x100000000+o)} -> {nearest_sym(0x100000000+o)}")
