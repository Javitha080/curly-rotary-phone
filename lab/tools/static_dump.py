"""Dump + decode statics 0x1003fb180..0x1003fb1a0 (BrickState / EnforceValid values)."""
import pathlib, struct
data = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd').read_bytes()

def rv(va, n):
    fo = va - 0x100000000
    if fo < 0 or fo + n > len(data):
        return b''
    return data[fo:fo+n]

for a in range(0x1003fb160, 0x1003fb1b0, 8):
    q = struct.unpack('<Q', rv(a, 8))[0]
    # chained ptr decode
    if (q >> 62) & 1:
        tag = 'bind' if ((q >> 62) & 3) in (1, 3) else '?'
        print(f'  {a:#x}: {q:#018x} ({tag}#{q & 0xFFFF})')
    else:
        va = 0x100000000 + (q & 0xFFFFFFFF)
        b = rv(va, 64)
        # could be a CFString struct or class name
        s = None
        if b:
            z = b.find(b'\x00')
            if 0 < z < 64 and all(32 <= c < 127 for c in b[:z]):
                s = b[:z].decode()
        print(f'  {a:#x}: {q:#018x} -> {va:#x} ' + (repr(s) if s else ''))
        # if it looks like a CFString struct, follow qword0..3
        if not s:
            for i in range(4):
                q2 = struct.unpack('<Q', rv(va + i*8, 8) or b'\x00'*8)[0]
                if (q2 >> 62) & 1:
                    continue
                v2 = 0x100000000 + (q2 & 0xFFFFFFFF)
                b2 = rv(v2, 64)
                if b2:
                    z2 = b2.find(b'\x00')
                    if 0 < z2 < 64 and all(32 <= c < 127 for c in b2[:z2]):
                        print(f'      q{i} -> {v2:#x} {b2[:z2].decode()!r}')
                        break
