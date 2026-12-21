"""Fix: (1) identify lockdownd cfstrings with correct struct layout;
(2) find mad callers of maLog/property-log via B (tail call) and ADR/ADRP+BLR."""
import struct

LD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd'
MAD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'

def read_at(path, fo, n):
    with open(path, 'rb') as f:
        f.seek(fo)
        return f.read(n)

def cfstr(path, va):
    raw = read_at(path, va - 0x100000000, 32)
    q0, q1, q2, q3 = struct.unpack('<QQQQ', raw)
    # per prior decode: one qword holds 0x0010 marker + low48 file offset; length is a small int
    cands = []
    for q in (q0, q1, q2, q3):
        if (q >> 48) == 0x0010:
            cands.append(('data', q & 0x0000FFFFFFFFFFFF))
        if 0 < q < 500:
            cands.append(('len', q))
    out = {'q': [hex(x) for x in (q0, q1, q2, q3)]}
    for kind, val in cands:
        if kind == 'data':
            s = b''
            with open(path, 'rb') as f:
                f.seek(val)
                while len(s) < 300:
                    c = f.read(1)
                    if c in (b'\x00', b''): break
                    s += c
            out['str'] = s.decode('utf-8', 'replace')
        else:
            out['len'] = val
    return out

def main():
    print('=== lockdownd cfstrings (fixed layout) ===')
    for va in (0x1000cdaa0, 0x1000cdc40, 0x1000cdfa0, 0x1000cdd80,
               0x1000cdb00, 0x1000cdb20, 0x1000cdbe0, 0x1000cdcc0,
               0x1000cdce0, 0x1000cdd00, 0x1000cdb40, 0x1000cdba0):
        try:
            info = cfstr(LD, va)
            print(f'  {hex(va)}: len={info.get("len")} {info.get("str")!r}')
        except Exception as e:
            print(f'  {hex(va)}: ERR {e}')

    # mad: scan __text for B (unconditional branch) to targets
    data = read_at(MAD, 0, 64)
    ncmds = struct.unpack_from('<I', data, 16)[0]
    # reuse simple: __text fo=0x1780 va=0x100001780 sz=0x34ca7c (from earlier run)
    tva, tsz, tfo = 0x100001780, 0x34ca7c, 0x1780
    text = read_at(MAD, tfo, tsz)
    TARGETS = {0x10033b730: 'maLog', 0x10033b21c: 'property-log'}
    print('\n=== B (tail-call) to targets ===')
    for i in range(0, len(text)-3, 4):
        w = struct.unpack_from('<I', text, i)[0]
        if (w & 0xFC000000) == 0x14000000:
            imm = w & 0x03FFFFFF
            if imm & 0x02000000: imm -= 0x04000000
            pc = tva + i
            tgt = pc + (imm << 2)
            if tgt in TARGETS:
                print(f'  b @ {hex(pc)} -> {hex(tgt)} {TARGETS[tgt]}')
    print('\n=== ADR materializations (bit31=0) + BLR ===')
    for i in range(0, len(text)-7, 4):
        w = struct.unpack_from('<I', text, i)[0]
        # ADR: op=0, bits28-24=10000
        if (w & 0x9F000000) == 0x10000000:
            immlo = (w >> 29) & 3
            immhi = (w >> 5) & 0x7FFFF
            imm = (immhi << 2) | immlo
            if imm & (1 << 20): imm -= (1 << 21)
            pc = tva + i
            val = pc + imm
            if val in TARGETS:
                rd_reg = w & 0x1F
                # check following BLR (0xd63f0000, rn==rd_reg)
                for k in range(1, 5):
                    w2 = struct.unpack_from('<I', text, i+4*k)[0]
                    if (w2 & 0xFFFFFC1F) == 0xD63F0000 and ((w2 >> 5) & 0x1F) == rd_reg:
                        print(f'  adr+blr @ {hex(pc)} -> {hex(val)} {TARGETS[val]}')
                        break
                    if (w2 & 0xFC000000) in (0x94000000, 0x14000000):
                        break

if __name__ == '__main__':
    main()
