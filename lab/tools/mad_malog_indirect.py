"""Find indirect references to maLog(0x10033b730) / property-log(0x10033b21c) in mad:
adrp+add loading the address, or raw pointers in data sections."""
import struct

MAD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
TARGETS = {0x10033b730: 'maLog', 0x10033b21c: 'property-log'}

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
                secs.append((segname, sectname, va, sz, fo))
                so += 80
        off += cmdsz
    return data, secs

def main():
    data, secs = load()
    # 1) scan __text for adrp+add computing target
    text = next(s for s in secs if s[1] == '__text')
    _, _, tva, tsz, tfo = text
    textbytes = data[tfo:tfo+tsz]
    print('=== adrp+add materializations in __text ===')
    for i in range(0, len(textbytes)-8, 4):
        w = struct.unpack_from('<I', textbytes, i)[0]
        if (w >> 24) & 0x1F != 0x10:
            continue
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20): imm -= (1 << 21)
        pc = tva + i
        page = (pc & ~0xFFF) + (imm << 12)
        rd_reg = w & 0x1F
        for k in range(1, 6):
            if i + 4*k + 4 > len(textbytes): break
            w2 = struct.unpack_from('<I', textbytes, i + 4*k)[0]
            if (w2 & 0xFFC00000) == 0x91000000:
                rn = (w2 >> 5) & 0x1F
                if rn != rd_reg: continue
                imm12 = (w2 >> 10) & 0xFFF
                if (w2 >> 22) & 1: imm12 <<= 12
                val = page + imm12
                if val in TARGETS:
                    print(f'  {hex(pc)} (+{k}): -> {hex(val)} {TARGETS[val]}')
                break
    # 2) raw 8-byte pointers in all sections
    print('\n=== raw pointers in sections ===')
    for segname, sectname, va, sz, fo in secs:
        blob = data[fo:fo+sz]
        for tgt, name in TARGETS.items():
            needle = struct.pack('<Q', tgt)
            start = 0
            while True:
                p = blob.find(needle, start)
                if p < 0: break
                print(f'  {hex(va+p)} ({segname}.{sectname}): {name}')
                start = p + 1

if __name__ == '__main__':
    main()
