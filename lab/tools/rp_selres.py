"""Resolve arm64e objc selector stubs (adrp+ldr selref; braa msgSend) in a thin Mach-O.

usage: py rp_selres.py <macho> <stub_hex> [stub_hex ...]
       py rp_selres.py <macho> --scan-objc   (dump all objc stub -> selector)
"""
import struct
import sys

sys.path.insert(0, "lab/tools")
import fastdis


def load(path):
    d, secs = fastdis.sections(path)
    return d, secs


def sec_for(secs, va, n=1):
    for s in secs:
        if s.addr <= va and va + n <= s.addr + s.size:
            return s
    return None


def rd(d, secs, va, n):
    s = sec_for(secs, va, n)
    if not s:
        return None
    o = s.offset + (va - s.addr)
    return d[o:o + n]


def cstr(d, secs, va, lim=300):
    s = sec_for(secs, va)
    if not s:
        return None
    end = min(s.addr + s.size, va + lim)
    o = s.offset + (va - s.addr)
    b = d[o:o + (end - va)]
    z = b.find(b"\x00")
    if z < 0:
        return None
    try:
        return b[:z].decode("utf-8")
    except UnicodeDecodeError:
        return None


def resolve_sel_stub(d, secs, stub):
    code = rd(d, secs, stub, 8)
    if not code or len(code) < 8:
        return None
    w0, w1 = struct.unpack("<II", code)
    if (w0 & 0x9F000000) != 0x90000000:
        return None
    rd0 = w0 & 0x1F
    immlo = (w0 >> 29) & 0x3
    immhi = (w0 >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= 1 << 21
    page = (stub & ~0xFFF) + (imm << 12)
    slot = None
    # ldr xN, [xN, #imm12*8]  (64-bit unsigned offset)
    if (w1 & 0xFFC00000) == 0xF9400000 and ((w1 >> 5) & 0x1F) == rd0 and (w1 & 0x1F) == rd0:
        imm12 = (w1 >> 10) & 0xFFF
        slot = page + imm12 * 8
    # add xN, xN, #imm12
    elif (w1 & 0xFF800000) == 0x91000000 and ((w1 >> 5) & 0x1F) == rd0 and (w1 & 0x1F) == rd0:
        imm12 = (w1 >> 10) & 0xFFF
        if (w1 >> 22) & 1:
            imm12 <<= 12
        slot = page + imm12
    if slot is None:
        return None
    raw = rd(d, secs, slot, 8)
    if not raw or len(raw) < 8:
        return None
    q = struct.unpack("<Q", raw)[0]
    tgt = 0x100000000 + (q & 0xFFFFFFFFF)
    s = cstr(d, secs, tgt, 200)
    if s and all(32 <= ord(c) < 127 for c in s):
        return s
    return None


def main(argv):
    path = argv[1]
    d, secs = load(path)
    if len(argv) > 2 and argv[2] == "--scan-objc":
        os_sec = next(s for s in secs if s.name == "__objc_stubs")
        n = 0
        for a in range(os_sec.addr, os_sec.addr + os_sec.size, 16):
            name = resolve_sel_stub(d, secs, a)
            if name:
                print(f"{a:#x} {name}")
                n += 1
        print(f"# {n} selectors", file=sys.stderr)
        return 0
    for x in argv[2:]:
        a = int(x, 16)
        print(f"{a:#x} {resolve_sel_stub(d, secs, a)}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
