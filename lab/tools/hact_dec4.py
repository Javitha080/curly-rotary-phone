"""Precise xrefs to exact hactivation string VAs + identify _use_hactivation callee."""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

P = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
d = open(P, 'rb').read()
TEXT_VA, TEXT_OFF, TEXT_SZ = 0x100000000, 0, 3997696
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

TARGETS = {
    0x1003b8b8f: 'short-circuit-log',
    0x1003b724b: 'allow-hactivation',
    0x1003b718f: 'hactivateoff',
    0x1003be0bf: 'DisableHactivation',
    0x1003becf1: 'hactivationEnabled(key)',
    0x1003b7227: 'disable-hactivation-ma=1',
}

def adrp_target(ip, w):
    if (w & 0x9F000000) != 0x90000000:
        return None
    immlo = (w >> 29) & 0x3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    return (ip & ~0xFFF) + (imm << 12)

region = d[TEXT_OFF:TEXT_OFF+TEXT_SZ]
print("== precise ADRP+ADD xrefs ==")
for o in range(0, len(region)-28, 4):
    w = struct.unpack_from('<I', region, o)[0]
    t = adrp_target(TEXT_VA+o, w)
    if t is None:
        continue
    for k in range(1, 7):
        o2 = o+4*k
        if o2+4 > len(region):
            break
        w2 = struct.unpack_from('<I', region, o2)[0]
        if (w2 & 0xFFC00000) == 0x91000000:
            ea = t + ((w2 >> 10) & 0xFFF)
            if ea in TARGETS:
                ip = TEXT_VA+o
                seq = []
                for insn in md.disasm(region[o:o+36], ip):
                    seq.append(f"{insn.mnemonic} {insn.op_str}")
                print(f"  {hex(ip)} -> {hex(ea)} [{TARGETS[ea]}]")
                print(f"      " + " ; ".join(seq))
                break

# identify callee of _use_hactivation: 0x1003521c0 and the global at 0x1003fb038
# find symbol containing 0x1003521c0 via symtab
magic, cputype, cpusub, filetype, ncmds, sizeofcmds, flags, res = struct.unpack_from('<IiiIIIII', d, 0)
off = 32
symoff = nsyms = stroff = None
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from('<II', d, off)
    if cmd == 0x2:
        symoff, nsyms, stroff, strsize = struct.unpack_from('<IIII', d, off+8)
    off += cmdsize
best = None
for i in range(nsyms):
    so = symoff + i*16
    n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from('<IBBhQ', d, so)
    if n_strx == 0 or stroff+n_strx >= len(d):
        continue
    end = d.find(b'\0', stroff+n_strx)
    nm = d[stroff+n_strx:end].decode(errors='replace')
    if 0x1003521c0 <= n_value < 0x100352300:
        print(f"  callee-region sym: {nm} @ {hex(n_value)}")
    if n_value == 0x1003521c0:
        print(f"  EXACT callee sym: {nm}")
# nearest symbol <= 0x1003521c0
nearest = None
for i in range(nsyms):
    so = symoff + i*16
    n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from('<IBBhQ', d, so)
    if n_strx == 0 or stroff+n_strx >= len(d):
        continue
    if n_value <= 0x1003521c0 and (nearest is None or n_value > nearest[1]):
        end = d.find(b'\0', stroff+n_strx)
        nm = d[stroff+n_strx:end].decode(errors='replace')
        nearest = (nm, n_value)
print(f"  nearest sym <= 0x1003521c0: {nearest}")

# disassemble 0x1003521c0 (what _use_hactivation actually calls)
print("\n== callee @ 0x1003521c0 ==")
fo = 0x1003521c0 - TEXT_VA
for insn in md.disasm(d[fo:fo+0x80], 0x1003521c0):
    print(f"  {hex(insn.address)}  {insn.mnemonic:8s} {insn.op_str}")

# global at 0x1003fb038 -> __DATA_CONST? segment map: __DATA_CONST vmaddr=0x1003fb000? Let's compute:
# __DATA_CONST vmaddr = 0x100000000 + 3997696 = 0x1003D1000? No: 0x100000000+0x3D0000=0x1003D0000... print from segs
off = 32
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from('<II', d, off)
    if cmd == 0x19:
        name = d[off+8:off+24].split(b'\0')[0].decode()
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from('<QQQQ', d, off+24)
        if vmaddr <= 0x1003fb038 < vmaddr+vmsize:
            delta = 0x1003fb038 - vmaddr
            fo2 = fileoff + delta
            val = struct.unpack_from('<Q', d, fo2)[0]
            print(f"\n  global 0x1003fb038 in {name}, fileoff={hex(fo2)}, value={hex(val)}")
        if vmaddr <= 0x1003d1c68 < vmaddr+vmsize:
            delta = 0x1003d1c68 - vmaddr
            fo2 = fileoff + delta
            val = struct.unpack_from('<Q', d, fo2)[0]
            print(f"  global 0x1003d1c68 in {name}, fileoff={hex(fo2)}, value={hex(val)}")
    off += cmdsize
