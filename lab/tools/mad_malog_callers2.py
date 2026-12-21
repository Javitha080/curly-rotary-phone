"""Widened caller scan for maLog(0x10033b730) / property-log(0x10033b21c) in mad.

Checks, over ALL executable sections (not just __text):
  1. ADR computing the exact target (within +-1MB)
  2. ADRP page == target page, with ADD imm12 == target low12 within 16 insns
  3. raw 8-byte pointer + low48-encoded pointer in any section
"""
import struct

MAD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
TARGETS = {0x10033b730: 'maLog', 0x10033b21c: 'property-log'}
PAGES = {t & ~0xFFF for t in TARGETS}

def load():
    with open(MAD, 'rb') as f:
        data = f.read()
    ncmds = struct.unpack_from('<I', data, 16)[0]
    off = 32
    secs = []
    for _ in range(ncmds):
        cmd, cmdsz = struct.unpack_from('<II', data, off)
        if cmd == 0x19:
            nsects = struct.unpack_from('<I', data, off+64)[0]
            so = off + 72
            for _s in range(nsects):
                sectname = data[so:so+16].split(b'\x00')[0].decode()
                segname = data[so+16:so+32].split(b'\x00')[0].decode()
                va, sz = struct.unpack_from('<QQ', data, so+32)
                fo = struct.unpack_from('<I', data, so+48)[0]
                flags = struct.unpack_from('<I', data, so+64)[0]
                secs.append((segname, sectname, va, sz, fo, flags))
                so += 80
        off += cmdsz
    return data, secs

def main():
    data, secs = load()
    exec_secs = [s for s in secs if s[5] & 0x80000000]  # S_ATTR_PURE_INSTRUCTIONS
    print('exec sections:', [(s[0], s[1], hex(s[2]), hex(s[3])) for s in exec_secs])

    for segname, sectname, tva, tsz, tfo, flags in exec_secs:
        blob = data[tfo:tfo+tsz]
        # 1) ADR
        for i in range(0, len(blob)-3, 4):
            w = struct.unpack_from('<I', blob, i)[0]
            if (w & 0x9F000000) == 0x10000000:  # ADR
                immlo = (w >> 29) & 3
                immhi = (w >> 5) & 0x7FFFF
                imm = (immhi << 2) | immlo
                if imm & (1 << 20):
                    imm -= (1 << 21)
                pc = tva + i
                val = pc + imm
                if val in TARGETS:
                    print(f'  ADR  {sectname} @ {hex(pc)} -> {hex(val)} {TARGETS[val]}')
        # 2) ADRP page match + ADD within 16 insns
        for i in range(0, len(blob)-3, 4):
            w = struct.unpack_from('<I', blob, i)[0]
            if (w >> 24) & 0x1F != 0x10:
                continue
            immlo = (w >> 29) & 3
            immhi = (w >> 5) & 0x7FFFF
            imm = (immhi << 2) | immlo
            if imm & (1 << 20):
                imm -= (1 << 21)
            pc = tva + i
            page = (pc & ~0xFFF) + (imm << 12)
            if page not in PAGES:
                continue
            rd_reg = w & 0x1F
            for k in range(1, 17):
                if i + 4*k + 4 > len(blob):
                    break
                w2 = struct.unpack_from('<I', blob, i + 4*k)[0]
                if (w2 & 0xFFC00000) == 0x91000000:
                    rn = (w2 >> 5) & 0x1F
                    if rn != rd_reg:
                        continue
                    imm12 = (w2 >> 10) & 0xFFF
                    if (w2 >> 22) & 1:
                        imm12 <<= 12
                    val = page + imm12
                    if val in TARGETS:
                        print(f'  ADRP+ADD {sectname} @ {hex(pc)} (+{k}) -> {hex(val)} {TARGETS[val]}')
                    break

    # 3) pointers anywhere
    print('=== raw/encoded pointers ===')
    for segname, sectname, va, sz, fo, flags in secs:
        blob = data[fo:fo+sz]
        for tgt, name in TARGETS.items():
            needle = struct.pack('<Q', tgt)
            start = 0
            while True:
                p = blob.find(needle, start)
                if p < 0:
                    break
                print(f'  exact {hex(va+p)} ({segname}.{sectname}): {name}')
                start = p + 1
            for p in range(0, len(blob)-7, 8):
                q = struct.unpack_from('<Q', blob, p)[0]
                if (q & 0x0000FFFFFFFFFFFF) == tgt and q != tgt:
                    print(f'  encoded {hex(va+p)} ({segname}.{sectname}): {name} q={hex(q)}')

if __name__ == '__main__':
    main()
