"""Xrefs to cfstring objects (short-circuit log 0x1003f00e8, hactivationEnabled
0x1003f5f68, allow-hactivation cfstring) + DeviceType init store to +0x15."""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

P = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
d = open(P, 'rb').read()

ncmds, = struct.unpack_from('<I', d, 16)
segs = []
off = 32
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from('<II', d, off)
    if cmd == 0x19:
        name = d[off+8:off+24].split(b'\0')[0].decode()
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from('<QQQQ', d, off+24)
        segs.append((name, vmaddr, vmsize, fileoff, filesize))
    off += cmdsize

TEXT = [s for s in segs if s[0]=='__TEXT'][0]
region = d[TEXT[3]:TEXT[3]+TEXT[4]]
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

def va2off(va):
    for name, vmaddr, vmsize, fileoff, filesize in segs:
        if vmaddr <= va < vmaddr+vmsize:
            delta = va-vmaddr
            if delta < filesize:
                return fileoff+delta
    return None

def adrp_target(ip, w):
    if (w & 0x9F000000) != 0x90000000:
        return None
    immlo = (w >> 29) & 0x3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    return (ip & ~0xFFF) + (imm << 12)

# find allow-hactivation cfstring (ptr == 0x1003b724b, fixup-decoded)
print("== cfstrings -> allow-hactivation 0x1003b724b ==")
allow_cf = []
for name, vmaddr, vmsize, fileoff, filesize in segs:
    if name not in ('__DATA_CONST', '__DATA'):
        continue
    region2 = d[fileoff:fileoff+filesize]
    for o in range(0, len(region2)-32, 8):
        ptr = struct.unpack_from('<Q', region2, o+16)[0]
        ln = struct.unpack_from('<Q', region2, o+24)[0]
        for c in (ptr, (ptr & 0xFFFFFFFFF)+0x100000000):
            if c == 0x1003b724b and 0 < ln < 4000:
                allow_cf.append(vmaddr+o)
                print(f"  {name}+{hex(o)} va={hex(vmaddr+o)} len={ln}")

CF_TARGETS = {0x1003f00e8: 'short-circuit-log', 0x1003f5f68: 'hactivationEnabled'}
for a in allow_cf:
    CF_TARGETS[a] = 'allow-hactivation'

# xrefs: adrp+add to cfstring va
print("\n== xrefs to cfstring objects ==")
xrefs = {}
for o in range(0, len(region)-36, 4):
    w = struct.unpack_from('<I', region, o)[0]
    t = adrp_target(TEXT[1]+o, w)
    if t is None:
        continue
    for k in range(1, 9):
        o2 = o+4*k
        if o2+4 > len(region):
            break
        w2 = struct.unpack_from('<I', region, o2)[0]
        if (w2 & 0xFFC00000) == 0x91000000:
            ea = t + ((w2 >> 10) & 0xFFF)
            if ea in CF_TARGETS:
                xrefs.setdefault(ea, []).append(TEXT[1]+o)
                break

for ea, ips in sorted(xrefs.items()):
    print(f"\n  {hex(ea)} [{CF_TARGETS[ea]}]:")
    for ip in ips:
        fo = va2off(ip)
        # find containing function: walk back for pacibsp
        start_fo = fo
        for back in range(0, 0x2000, 4):
            if fo-back-4 < 0:
                break
            w = struct.unpack_from('<I', d, fo-back-4)[0]
            # pacibsp = 0xD503237F
            if w == 0xD503237F:
                start_fo = fo-back-4
                break
        fn_va = None
        for name, vmaddr, vmsize, fileoff, filesize in segs:
            if fileoff <= start_fo < fileoff+filesize:
                fn_va = vmaddr + (start_fo-fileoff)
                break
        seq = [f"{i.mnemonic} {i.op_str}" for i in md.disasm(d[fo:fo+64], ip)]
        print(f"    xref {hex(ip)} (fn ~{hex(fn_va) if fn_va else '?'})")
        print(f"      " + " ; ".join(seq[:10]))

# BL callers of functions containing xrefs — print more context for each unique fn
print("\n== context windows ==")
seen = set()
for ea, ips in sorted(xrefs.items()):
    for ip in ips:
        fo = va2off(ip)
        start_fo = fo
        for back in range(0, 0x2000, 4):
            if fo-back-4 < 0:
                break
            w = struct.unpack_from('<I', d, fo-back-4)[0]
            if w == 0xD503237F:
                start_fo = fo-back-4
                break
        if start_fo in seen:
            continue
        seen.add(start_fo)
        fn_va = None
        for name, vmaddr, vmsize, fileoff, filesize in segs:
            if fileoff <= start_fo < fileoff+filesize:
                fn_va = vmaddr + (start_fo-fileoff)
                break
        print(f"\n  --- fn {hex(fn_va)} (xref at {hex(ip)}) ---")
        a = max(start_fo, fo-0x100)
        b = min(len(d), fo+0x200)
        for insn in md.disasm(d[a:b], None if False else (fn_va + (a-start_fo))):
            mark = "  <<<" if insn.address == ip else ""
            print(f"    {hex(insn.address)}  {insn.mnemonic:8s} {insn.op_str}{mark}")
            if insn.address > ip + 0x180:
                break

# DeviceType init: full length — scan for strb to [reg, #0x15]
print("\n== strb to #0x15 in DeviceType init region (0x1002eb6c8..0x1002ec4d0) ==")
a = va2off(0x1002eb6c8)
b = va2off(0x1002ec4d0)
for insn in md.disasm(d[a:b], 0x1002eb6c8):
    if insn.mnemonic == 'strb' and '#0x15' in insn.op_str:
        print(f"  {hex(insn.address)}  {insn.mnemonic} {insn.op_str}")
