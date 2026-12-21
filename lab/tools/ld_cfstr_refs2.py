import struct, pathlib
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

ld = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd').read_bytes()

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
secs = sections(ld)
taddr = toff = tsize = None
cfaddr = cfoff = cfsize = None
for seg, sect, addr, size, fileoff in secs:
    if seg == '__TEXT' and sect == '__text':
        taddr, toff, tsize = addr, fileoff, size
    if sect == '__cfstring':
        cfaddr, cfoff, cfsize = addr, fileoff, size
region = ld[toff:toff+tsize]

def cfstring_at(va):
    i = va - cfaddr
    if i < 0 or i + 32 > cfsize: return None
    ptr = struct.unpack_from('<Q', ld, cfoff + i + 16)[0]
    ln = struct.unpack_from('<Q', ld, cfoff + i + 24)[0]
    pfo = ptr & 0xFFFFFFFF
    s = ld[pfo:pfo+min(ln, 80)].split(b'\0')[0]
    return pfo, ln, s

# real hactivation cfstrings (data field matched literal fileoffs)
real_cf = {
    0x1000cdbe0: 'ShouldHactivate',
    0x1000cdc60: 'dev-board',
    0x1000cdc80: 'we-are-overriding',
    0x1000cdca0: 'no-override',
    0x1000cdcc0: 'product_type',
    0x1000cdce0: 'has_telephony+should_hactivate',
    0x1000cdd00: 'baseband_class',
    0x1000cdb40: 'MachineHack',
    0x1000cdba0: 'Overriding machine type with',
}
# cell-target cfstrings from earlier decode
cell_cf = {
    0x1000cd100: 'cell-target', 0x1000cd140: 'cell-target', 0x1000cd160: 'cell-target',
    0x1000cd180: 'cell-target', 0x1000cd1a0: 'cell-target', 0x1000cd1b0: 'cell-target',
    0x1000cd1c0: 'cell-target', 0x1000cd1d0: 'cell-target', 0x1000cd1e0: 'cell-target',
}

out = []
def P(s):
    out.append(s)

P('=== cfstring decode: cell-target set ===')
for va in sorted(cell_cf):
    r = cfstring_at(va)
    if r:
        pfo, ln, s = r
        P('  0x%x: data_fo=0x%x len=%d str=%r' % (va, pfo, ln, s))
    else:
        P('  0x%x: NOT in cfstring section' % va)

P('\n=== cfstring decode: real set ===')
for va in sorted(real_cf):
    r = cfstring_at(va)
    if r:
        pfo, ln, s = r
        P('  0x%x (%s): data_fo=0x%x len=%d str=%r' % (va, real_cf[va], pfo, ln, s))

# all addresses to hunt
addrs = {}
for va in list(real_cf) + list(cell_cf):
    addrs.setdefault(va, []).append('cfstr:' + real_cf.get(va, cell_cf.get(va, '?')))
# cells from earlier decode (raw 8-byte = fixup-encoded cfstring ptr)
const_addr = const_off = const_size = None
for seg, sect, addr, size, fileoff in secs:
    if seg == '__DATA_CONST' and sect == '__const':
        const_addr, const_off, const_size = addr, fileoff, size
cells = []
for fo_off in range(0, const_size - 8, 8):
    cell_va = const_addr + fo_off
    val = struct.unpack_from('<Q', ld, const_off + fo_off)[0]
    lo = val & 0xFFFFFFFFFFFF
    if 0x100000000 <= lo <= 0x100100000:
        tgt = lo
        if tgt in real_cf or tgt in cell_cf:
            cells.append((cell_va, val, tgt))
            addrs.setdefault(cell_va, []).append('cell->0x%x' % tgt)
P('\n=== cells pointing at target cfstrings ===')
for cell_va, val, tgt in cells:
    P('  cell 0x%x = 0x%x -> cfstring 0x%x' % (cell_va, val, tgt))

P('\n=== instruction refs (adrp+add / adrp+ldr / ADR / ldr-literal) ===')
def find_refs(target_va, label):
    hits = []
    page = target_va & ~0xFFF
    imm12 = target_va & 0xFFF
    for i in range(0, len(region)-4, 4):
        w = struct.unpack_from('<I', region, i)[0]
        pc = taddr + i
        # ADRP
        if (w & 0x9F000000) == 0x90000000:
            immlo = (w >> 29) & 3; immhi = (w >> 5) & 0x7FFFF
            imm = sx((immhi << 2) | immlo, 21) << 12
            pg = (pc & ~0xFFF) + imm
            if pg == page:
                # look ahead 32 insns for ADD (to target) or LDR (cell)
                for k in range(1, 33):
                    if i + 4*k >= len(region): break
                    w2 = struct.unpack_from('<I', region, i + 4*k)[0]
                    if (w2 & 0xFF800000) == 0x91000000:  # ADD imm
                        tgt2 = pg + ((w2 >> 10) & 0xFFF)
                        if tgt2 == target_va:
                            hits.append(('adrp+add', pc, taddr + i + 4*k))
                            break
                    if (w2 & 0xFFC00000) == 0xF9400000:  # LDR imm
                        tgt2 = pg + (((w2 >> 10) & 0xFFF) << 3)
                        if tgt2 == target_va:
                            hits.append(('adrp+ldr', pc, taddr + i + 4*k))
                            break
                    if (w2 & 0xFF000000) == 0x54000000 or (w2 & 0xFC000000) == 0x54000000:
                        pass
        # ADR
        if (w & 0x9F000000) == 0x10000000:
            immlo = (w >> 29) & 3; immhi = (w >> 5) & 0x7FFFF
            imm = sx((immhi << 2) | immlo, 21)
            if pc + imm == target_va:
                hits.append(('adr', pc, pc))
        # LDR literal (32-bit)
        if (w & 0xFF000000) == 0x58000000:
            imm = ((w >> 5) & 0x7FFFF)
            if imm & 0x400000: imm -= 0x800000
            lit = pc + imm * 4
            if lit == target_va:
                hits.append(('ldr-lit', pc, lit))
    return hits

for va, labels in sorted(addrs.items()):
    hits = find_refs(va, labels)
    if hits:
        P('  0x%x [%s]: %s' % (va, ','.join(labels), ['%s@0x%x' % (h[0], h[1]) for h in hits]))
    else:
        P('  0x%x [%s]: NONE' % (va, ','.join(labels)))

P('\n=== raw 8-byte scan in whole file for cfstring/cell VAs (raw or fixup-encoded) ===')
targets8 = list(real_cf) + list(cell_cf) + [c[0] for c in cells]
for va in targets8:
    raw = struct.pack('<Q', va)
    enc = struct.pack('<Q', 0x8001000000000000 | (va & 0xFFFFFFFFFFFF))
    enc2 = struct.pack('<Q', (va & 0xFFFFFFFFFFFF))  # plain low48
    hits = []
    start = 0
    while True:
        p = ld.find(raw, start)
        if p < 0: break
        hits.append(('raw', hex(p)))
        start = p + 1
    start = 0
    while True:
        p = ld.find(enc, start)
        if p < 0: break
        hits.append(('enc8001', hex(p)))
        start = p + 1
    if hits:
        P('  0x%x: %s' % (va, hits))

pathlib.Path(r'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\ld_cfstr_refs2.txt').write_text('\n'.join(out), encoding='utf-8')
print('\n'.join(out))
