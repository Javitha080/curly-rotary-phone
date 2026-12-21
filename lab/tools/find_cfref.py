"""Fast CFString xref finder for arm64 Mach-O binaries.

Finds the __cfstring object for a literal and all ADRP+ADD / ADRP+LDR
references to it in __TEXT,__text, with containing symbol names.

Usage:
  python find_cfref.py <binary> <literal> [<literal> ...]
"""
from __future__ import annotations

import bisect
import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _xrefs as X  # noqa: E402

LC_SEGMENT_64 = 0x19
S_ZEROFILL = 0x1


def parse_sections(raw: bytes):
    ncmds = struct.unpack_from("<I", raw, 16)[0]
    off = 32
    segs = []
    sects = []
    for _ in range(ncmds):
        cmd, size = struct.unpack_from("<II", raw, off)
        if cmd == LC_SEGMENT_64:
            name = raw[off + 8:off + 24].rstrip(b"\x00").decode()
            va, vs, fo, fs = struct.unpack_from("<QQQQ", raw, off + 24)
            nsects = struct.unpack_from("<I", raw, off + 64)[0]
            segs.append((name, va, vs, fo, fs))
            so = off + 72
            for _k in range(nsects):
                sname = raw[so:so + 16].rstrip(b"\x00").decode()
                sseg = raw[so + 16:so + 32].rstrip(b"\x00").decode()
                addr, sz = struct.unpack_from("<QQ", raw, so + 32)
                foff = struct.unpack_from("<I", raw, so + 48)[0]
                flags = struct.unpack_from("<I", raw, so + 64)[0]
                sects.append((sseg, sname, addr, sz, foff, flags))
                so += 80
        off += size
    return segs, sects


def va_to_off(segs, va):
    for _n, sva, _vs, fo, fs in segs:
        if sva <= va < sva + fs:
            return fo + (va - sva)
    return None


def off_to_va(segs, off):
    for _n, sva, _vs, fo, fs in segs:
        if fo <= off < fo + fs:
            return sva + (off - fo)
    return None


def find_cstring(raw, segs, sects, text: bytes) -> int | None:
    for sseg, sname, addr, sz, foff, flags in sects:
        if flags & S_ZEROFILL:
            continue
        blob = raw[foff:foff + sz]
        i = blob.find(text + b"\x00")
        if i >= 0:
            return addr + i
    return None


def find_cfstring(raw, segs, sects, cstr_va: int) -> int | None:
    import struct as st
    for sseg, sname, addr, sz, foff, flags in sects:
        if sname != "__cfstring" or flags & S_ZEROFILL:
            continue
        for i in range(0, sz, 32):
            isa, fl, ptr, ln = st.unpack_from("<QQQQ", raw, foff + i)
            if ptr == cstr_va:
                return addr + i
    return None


def insns(raw, segs, sects):
    for sseg, sname, addr, sz, foff, flags in sects:
        if sname != "__text" or flags & S_ZEROFILL:
            continue
        end = foff + sz
        o = foff
        while o + 4 <= end:
            w = struct.unpack_from("<I", raw, o)[0]
            yield addr + (o - foff), w, o
            o += 4


def decode_adrp(w, pc):
    if (w & 0x9F000000) != 0x90000000:
        return None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= 1 << 21
    return (pc & ~0xFFF) + (imm << 12), (w & 0x1F)


def decode_add_imm(w):
    if (w & 0x7F000000) != 0x11000000:
        return None
    sf = (w >> 31) & 1
    if not sf:
        return None
    shift = (w >> 22) & 3
    imm = (w >> 10) & 0xFFF
    if shift == 1:
        imm <<= 12
    return imm, (w & 0x1F), ((w >> 5) & 0x1F)


def decode_ldr_uoff(w):
    # LDR (immediate, unsigned offset), 64-bit: 0xF9400000 mask 0xFFC00000
    if (w & 0xFFC00000) != 0xF9400000:
        return None
    imm = ((w >> 10) & 0xFFF) * 8
    rn = (w >> 5) & 0x1F
    rt = w & 0x1F
    return imm, rn, rt


def main() -> int:
    if len(sys.argv) < 3:
        print("usage: find_cfref.py <binary> <literal> [...]")
        return 2
    raw = pathlib.Path(sys.argv[1]).read_bytes()
    segs, sects = parse_sections(raw)
    syms = X.load_syms(raw, X.parse(sys.argv[1])[2])
    addrs = [a for a, _n in syms]

    words = list(insns(raw, segs, sects))
    by_pc = {pc: (w, o) for pc, w, o in words}

    for lit in sys.argv[2:]:
        cva = find_cstring(raw, segs, sects, lit.encode())
        print(f"== {lit}: cstring={cva and hex(cva)}", flush=True)
        if cva is None:
            continue
        cf = None
        for sseg, sname, addr, sz, foff, flags in sects:
            if sname == "__cfstring":
                for i in range(0, sz, 32):
                    if flags & S_ZEROFILL:
                        break
                    isa, fl, ptr, ln = struct.unpack_from("<QQQQ", raw, foff + i)
                    if ptr == cva:
                        cf = addr + i
                        break
        print(f"   cfstring={cf and hex(cf)}", flush=True)
        if cf is None:
            continue
        hits = []
        for pc, w, o in words:
            ad = decode_adrp(w, pc)
            if not ad:
                continue
            page, rd = ad
            nxt = by_pc.get(pc + 4)
            if not nxt:
                continue
            nw, _no = nxt
            aim = decode_add_imm(nw)
            if aim and aim[2] == rd:
                imm, _rn, rdd = aim
                if page + imm == cf:
                    hits.append((pc, "adrp+add", rdd))
                continue
            ld = decode_ldr_uoff(nw)
            if ld and ld[1] == rd:
                imm, _rn, rdd = ld
                slot = page + imm
                so = va_to_off(segs, slot)
                if so is not None:
                    val = struct.unpack_from("<Q", raw, so)[0]
                    if val == cf:
                        hits.append((pc, "adrp+ldr", rdd))
        for pc, kind, rd in hits:
            print(f"   {hex(pc)} {kind} x{rd}  {X.containing(syms, addrs, pc)}", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
