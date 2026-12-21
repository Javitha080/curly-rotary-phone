"""(1) Control-check mad BL scanner + low48 pointer scan (fixup-encoded);
(2) identify lockdownd cstrings + compute BL targets at hactivation sites."""
import struct

LD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd'
MAD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'

def rd(path, fo, n):
    with open(path, 'rb') as f:
        f.seek(fo)
        return f.read(n)

def cstr_at(path, va, n=120):
    b = rd(path, va - 0x100000000, n)
    z = b.find(b'\x00')
    return b[:z if z >= 0 else n].decode('utf-8', 'replace')

def main():
    # --- lockdownd: cstrings + bl targets ---
    print('=== lockdownd cstrings ===')
    for va in (0x1000a39ea, 0x1000a3a68, 0x1000a3a89, 0x1000a3aa7,
               0x1000a3ac8, 0x1000a3ada, 0x1000a3b02, 0x1000a39ea):
        try:
            print(f'  {hex(va)}: {cstr_at(LD, va)!r}')
        except OSError as e:
            print(f'  {hex(va)}: INVALID ({e})')

    print('\n=== lockdownd bl targets ===')
    for pc in (0x10002b844, 0x10002b854, 0x10002b86c, 0x10002b884,
               0x10002b994, 0x10002b9b8, 0x10002b9f8, 0x10002ba18,
               0x10002b8c8, 0x10002b8dc):
        w = struct.unpack('<I', rd(LD, pc - 0x100000000, 4))[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x03FFFFFF
            if imm & 0x02000000: imm -= 0x04000000
            tgt = pc + (imm << 2)
            print(f'  bl @ {hex(pc)} -> {hex(tgt)}')
        else:
            print(f'  {hex(pc)}: not bl (w={hex(w)})')

    # --- mad: control BL count + low48 pointer scan ---
    print('\n=== mad BL control ===')
    tva, tsz, tfo = 0x100001780, 0x34ca7c, 0x1780
    text = rd(MAD, tfo, tsz)
    nbl = 0
    for i in range(0, len(text)-3, 4):
        w = struct.unpack_from('<I', text, i)[0]
        if (w & 0xFC000000) == 0x94000000:
            nbl += 1
    print(f'  total BL in __text: {nbl}')

    print('=== mad low48 pointer scan (fixup-encoded) ===')
    # scan __DATA and __DATA_CONST for qwords whose low 48 bits == target
    with open(MAD, 'rb') as f:
        data = f.read()
    ncmds = struct.unpack_from('<I', data, 16)[0]
    off = 32
    for _ in range(ncmds):
        cmd, cmdsz = struct.unpack_from('<II', data, off)
        if cmd == 0x19:
            segname = data[off+8:off+24].split(b'\x00')[0].decode()
            if segname in ('__DATA', '__DATA_CONST'):
                vmaddr, vmsz = struct.unpack_from('<QQ', data, off+24)
                fileoff = struct.unpack_from('<Q', data, off+40)[0]
                blob = data[fileoff:fileoff+vmsz]
                for tgt, name in ((0x10033b730, 'maLog'), (0x10033b21c, 'property-log')):
                    needle = struct.pack('<Q', tgt)
                    start = 0
                    while True:
                        p = blob.find(needle, start)
                        if p < 0: break
                        print(f'  {hex(vmaddr+p)} ({segname}): {name} exact')
                        start = p + 1
                    # low48 mask scan (4-byte aligned)
                    for p in range(0, len(blob)-7, 8):
                        q = struct.unpack_from('<Q', blob, p)[0]
                        if (q & 0x0000FFFFFFFFFFFF) == tgt and q != tgt:
                            print(f'  {hex(vmaddr+p)} ({segname}): {name} encoded={hex(q)}')
        off += cmdsz

if __name__ == '__main__':
    main()
