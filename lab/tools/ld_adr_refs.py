import struct, pathlib
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

def sections(data):
    ncmds = struct.unpack_from('<I', data, 16)[0]
    off = 32; out = []
    for i in range(ncmds):
        cmd, cmdsize = struct.unpack_from('<II', data, off)
        if cmd == 0x19:
            nsects = struct.unpack_from('<I', data, off + 64)[0]
            so = off + 72
            for _ in range(nsects):
                sectname = data[so:so+16].split(b'\0')[0].decode()
                segname = data[so+16:so+32].split(b'\0')[0].decode()
                addr, size = struct.unpack_from('<QQ', data, so + 32)
                fileoff = struct.unpack_from('<I', data, so + 48)[0]
                out.append((segname, sectname, addr, size, fileoff))
                so += 80
        off += cmdsize
    return out

def sx(v, b): return v - (1<<b) if v & (1<<(b-1)) else v
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

ld = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd').read_bytes()
secs = sections(ld)
taddr = toff = tsize = None
for seg, sect, addr, size, fileoff in secs:
    if seg == '__TEXT' and sect == '__text':
        taddr, toff, tsize = addr, fileoff, size
region = ld[toff:toff+tsize]

interest = {
    0x9ea: 'ShouldHactivate',
    0xa68: 'This is some kinda dev board: %s',
    0xa89: 'we are overriding hactivation',
    0xaa7: 'no hactivation override detected',
    0xac8: 'product_type: %@',
    0xada: 'has_telephony: %s, should_hactivate: %s',
    0xb02: 'baseband_class: %d',
    0x39ea: '? ShouldHactivate at 0x1000a39ea? no',
}
# correct VA of ShouldHactivate string: fileoff 0xa39ea -> va 0x1000a39ea -> page offset 0x9ea (page 0x1000a3000)
# already in dict.

# 1) ADR scan: ADR Xd, label  (op 0x10000000, immlo 29-30, immhi 5-23, Rd 0-4)
#    target = pc + SignExtend(immhi:immlo, 21)
print('=== ADR refs to 0x1000a3xxx strings ===')
adr_hits = {}
for i in range(0, len(region)-4, 4):
    w = struct.unpack_from('<I', region, i)[0]
    if (w & 0x9F000000) == 0x10000000:
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = sx((immhi << 2) | immlo, 21)
        pc = taddr + i
        tgt = pc + imm
        if 0x1000a39ea <= tgt <= 0x1000a3b10:
            off = tgt - 0x1000a3000
            if off in interest:
                adr_hits.setdefault(off, []).append(pc)
for off, name in sorted(interest.items()):
    print('  0x%-5x %-40s ADR refs=%s' % (off, name, [hex(p) for p in adr_hits.get(off, [])] or 'NONE'))

# 2) ldr-literal pool scan: LDR Xd, label (0x58000000 mask 0xFF000000), target = pc + SignExtend(imm19:00,21)<<2
#    -> points at a pointer in __TEXT (literal pool) holding the string VA
print('\n=== ldr-literal pointers to string VAs ===')
str_vas = {0x1000a3000 + off for off in interest}
for i in range(0, len(region)-4, 4):
    w = struct.unpack_from('<I', region, i)[0]
    if (w & 0xFF000000) == 0x58000000:
        imm19 = (w >> 5) & 0x7FFFF
        imm = sx(imm19, 19) << 2
        pc = taddr + i
        pool = pc + imm
        fo = pool - 0x100000000
        if 0 <= fo + 8 <= len(ld):
            ptr = struct.unpack_from('<Q', ld, fo)[0]
            if ptr in str_vas:
                print('  0x%x: ldr -> pool 0x%x -> 0x%x (%s)' % (pc, pool, ptr, interest[ptr - 0x1000a3000]))

# 3) decode the dev-board function cluster: find function start before 0x10002b85c
#    scan backwards for pacibsp/sub sp or the first instruction after a ret/br
print('\n=== function containing 0x10002b85c ===')
start = None
for addr in range(0x10002b85c, 0x10002b000, -4):
    fo = addr - taddr
    w = struct.unpack_from('<I', region, fo)[0]
    # pacibsp = 0xd503237f ; stp x29,x30 typical prolog: stp x29, x30, [sp, #-N]! = 0xa9b...7bfd
    if w == 0xd503237f:
        start = addr
        break
    if (w & 0xFFE003E0) == 0xA98003E0 and (w & 0x1F) == 0x1e and (w & 0x3E0) == 0x3E0:
        # stp with writeback pre-index and x30 -> possible prolog
        start = addr
        break
print('func start candidate: %s' % (hex(start) if start else 'NOT FOUND (continue from 0x10002b85c)'))
if start:
    seq = []
    for ins in md.disasm(ld[start - taddr: start - taddr + 0x400], start):
        seq.append('0x%x: %s %s' % (ins.address, ins.mnemonic, ins.op_str))
        if ins.mnemonic == 'ret' and len(seq) > 10:
            break
        if len(seq) >= 160:
            break
    pathlib.Path(r'lab\logs\ld_devboard_func.txt').write_text('\n'.join(seq), encoding='utf-8')
    print('wrote lab/logs/ld_devboard_func.txt (%d insns)' % len(seq))
