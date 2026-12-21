import struct, pathlib, sys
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

def cstr_at(va):
    fo = va - 0x100000000
    if 0 <= fo < len(ld):
        end = ld.index(b'\x00', fo)
        s = ld[fo:end]
        try:
            t = s.decode('utf-8')
            return t
        except Exception:
            return None
    return None

def dump_func(target):
    i0 = target - taddr
    if not (0 <= i0 < len(region)):
        print('target out of __text'); return
    # scan back for ret or pacibsp boundary
    fstart = None
    for k in range(0, 0x8000, 4):
        if i0 - k < 0: break
        w = struct.unpack_from('<I', region, i0 - k)[0]
        if w == 0xd503233f:  # pacibsp
            fstart = taddr + i0 - k
            break
        if w == 0xd65f03c0 and k > 0:  # ret
            fstart = taddr + i0 - k + 4
            break
    if fstart is None:
        print('no prologue found'); return
    buf = region[fstart - taddr: fstart - taddr + 0x1400]
    seq = []
    for ins in md.disasm(buf, fstart):
        seq.append((ins.address, ins.mnemonic, ins.op_str))
    # end at first ret followed closely by pacibsp / sub-sp prologue, cap 1200
    out = []
    ret_i = None
    for idx, (a, m, o) in enumerate(seq):
        out.append((a, m, o))
        if m == 'ret':
            ret_i = idx
            # check next few for prologue
            nxt = seq[idx+1:idx+4]
            if any(nm == 'pacibsp' for _, nm, _ in nxt):
                break
            if idx > 8:
                break
        if len(out) > 1400:
            break
    print('=== func 0x%x - 0x%x (%d instrs) ===' % (fstart, out[-1][0], len(out)))
    for idx, (a, m, o) in enumerate(out):
        line = '0x%x: %s %s' % (a, m, o)
        # resolve adrp+add string refs
        if m == 'adrp':
            try:
                tgt = int(o.split('#')[1], 16)
            except Exception:
                tgt = None
            if tgt is not None:
                for k in range(idx+1, min(idx+7, len(out))):
                    a2, m2, o2 = out[k]
                    if m2 == 'add':
                        try:
                            imm = int(o2.split('#')[1], 16)
                        except Exception:
                            break
                        s = cstr_at(tgt + imm)
                        if s is not None and 2 <= len(s) < 120 and all(32 <= ord(c) < 127 for c in s):
                            line += '   ; "%s"' % s
                        break
                    if m2 in ('bl', 'b', 'ret'):
                        break
        print(line)

for t in (0x10002dcbc, 0x100011d10):
    dump_func(t)
    print()
