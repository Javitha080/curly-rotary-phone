"""Find all BL callers of maLog(0x10033b730) and property-log(0x10033b21c) in mobileactivationd."""
import struct, sys

MAD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
TEXT_VA = 0x100000000
TARGETS = {0x10033b730: 'maLog', 0x10033b21c: 'property-log'}

def load():
    with open(MAD, 'rb') as f:
        data = f.read()
    # __text: va=0x100001000-ish; use segment headers from mach-o 64
    # minimal parse: find __text section
    assert data[:4] == b'\xcf\xfa\xed\xfe'
    ncmds = struct.unpack_from('<I', data, 16)[0]
    off = 32
    text_va = text_fo = text_sz = None
    for _ in range(ncmds):
        cmd, cmdsz = struct.unpack_from('<II', data, off)
        if cmd == 0x19:  # LC_SEGMENT_64
            segname = data[off+8:off+24].split(b'\x00')[0].decode()
            nsects = struct.unpack_from('<I', data, off+64)[0]
            so = off + 72
            for _s in range(nsects):
                sectname = data[so:so+16].split(b'\x00')[0].decode()
                va, sz = struct.unpack_from('<QQ', data, so+32)
                fo = struct.unpack_from('<I', data, so+48)[0]
                if sectname == '__text':
                    text_va, text_sz, text_fo = va, sz, fo
                so += 80
        off += cmdsz
    return data, text_va, text_sz, text_fo

def main():
    data, tva, tsz, tfo = load()
    print(f'__text va={hex(tva)} sz={hex(tsz)} fo={hex(tfo)}')
    text = data[tfo:tfo+tsz]
    hits = {k: [] for k in TARGETS}
    for i in range(0, len(text)-3, 4):
        w = struct.unpack_from('<I', text, i)[0]
        if (w & 0xFC000000) == 0x94000000:  # BL
            imm26 = w & 0x03FFFFFF
            if imm26 & 0x02000000:
                imm26 -= 0x04000000
            pc = tva + i
            tgt = pc + (imm26 << 2)
            if tgt in TARGETS:
                hits[tgt].append(pc)
    for tgt, name in TARGETS.items():
        print(f'\n{name} @ {hex(tgt)}: {len(hits[tgt])} callers')
        for pc in hits[tgt]:
            print(f'  bl @ {hex(pc)}')

if __name__ == '__main__':
    main()
