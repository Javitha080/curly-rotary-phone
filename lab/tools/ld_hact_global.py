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

# 1) global ADD-imm scan: any add xN,xM,#imm with imm in target set (shift 0)
targets = {0x9ea: 'ShouldHactivate', 0xa89: 'we are overriding hactivation',
           0xaa7: 'no hactivation override detected', 0xada: 'has_telephony: %s, should_hactivate: %s',
           0xac8: 'product_type: %@', 0xb02: 'baseband_class: %d', 0xa68: 'This is some kinda dev board: %s'}
print('=== global ADD-imm scan (window 40 back for adrp) ===')
hits = []
for i in range(0, len(region)-4, 4):
    w = struct.unpack_from('<I', region, i)[0]
    if (w & 0xFF800000) == 0x91000000:
        imm = (w >> 10) & 0xFFF
        if imm in targets:
            pc = taddr + i
            hits.append(pc)
            # look back up to 40 instrs for adrp targeting 0x1000a3000
            base_found = None
            for k in range(1, 41):
                if i - 4*k < 0: break
                w2 = struct.unpack_from('<I', region, i - 4*k)[0]
                if (w2 & 0x9F000000) == 0x90000000:
                    immlo = (w2 >> 29) & 3; immhi = (w2 >> 5) & 0x7FFFF
                    imm2 = sx((immhi << 2) | immlo, 21) << 12
                    pc2 = taddr + i - 4*k
                    if ((pc2 & ~0xFFF) + imm2) == 0x1000a3000:
                        base_found = pc2
                        break
            print('  0x%x: add ..., #0x%x (%s)  adrp-base=%s' % (pc, imm, targets[imm], hex(base_found) if base_found else 'NONE-in-40'))

# 2) function containing 0x10002b85c: find prologue (pacibsp or stp x29,x30) scanning back
start_va = 0x10002b85c
i0 = start_va - taddr
fstart = None
for k in range(0, 0x4000, 4):
    if i0 - k < 0: break
    w = struct.unpack_from('<I', region, i0 - k)[0]
    # pacibsp = 0xd503233f ; adrp-based prologues: stp x29,x30 -> a9 xx 7b d6 pattern etc
    if w == 0xd503233f:
        fstart = taddr + i0 - k
        break
    # ret (c0 03 5f d6) => boundary: function starts after it
    if w == 0xd65f03c0 and k > 0:
        fstart = taddr + i0 - k + 4
        break
print('\n=== function containing 0x10002b85c: start=0x%x ===' % (fstart or 0))

# find end: next ret after start... just disasm 0x600 bytes and stop at ret that is followed by pacibsp/pacibsp-like
end_va = start_va + 0x800
buf = region[fstart - taddr: end_va - taddr]
seq_all = []
for ins in md.disasm(buf, fstart):
    seq_all.append((ins.address, ins.mnemonic, ins.op_str, ins.bytes))
# find last ret before next function prologue: print until we've seen ret and next pacibsp
out_lines = []
ret_seen = False
for addr, m, o, b in seq_all:
    out_lines.append((addr, m, o))
    if m == 'ret':
        ret_seen = True
    elif ret_seen and (m == 'pacibsp' or (m == 'sub' and 'sp' in o and o.endswith('!'))):
        break

print('function length: %d instrs' % len(out_lines))

# resolve string refs (adrp+add window 12) inside this function
def cstr_at(va):
    fo = va - 0x100000000
    if 0 <= fo < len(ld):
        end = ld.index(b'\x00', fo)
        s = ld[fo:end]
        try:
            return s.decode('utf-8')
        except Exception:
            return repr(s)
    return None

addrs = [a for a, _, _ in out_lines]
for idx, (addr, m, o) in enumerate(out_lines):
    if m == 'adrp':
        # parse target
        try:
            tgt = int(o.split('#')[1], 16)
        except Exception:
            continue
        if tgt == 0x1000a3000 or tgt == 0x1000cd000 or tgt == 0x1000c3000:
            # look for add in next 6
            for k in range(idx+1, min(idx+7, len(out_lines))):
                a2, m2, o2 = out_lines[k]
                if m2 == 'add':
                    try:
                        imm = int(o2.split('#')[1], 16)
                        sva = tgt + imm
                        s = cstr_at(sva)
                        if s is not None and 3 <= len(s) < 90 and s.isprintable():
                            print('  0x%x: -> 0x%x %r' % (addr, sva, s))
                            break
                    except Exception:
                        pass
                if m2 in ('bl', 'b', 'ret'):
                    break
