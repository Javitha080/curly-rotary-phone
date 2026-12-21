"""Find code references in a Mach-O.

Usage:
  python _xrefs.py <binary> slot   <VA>   # ADRP+{LDR,ADD} that resolve to VA (data slot)
  python _xrefs.py <binary> call   <VA>   # BL/B that targets VA (function start)
  python _xrefs.py <binary> string <text> # cstring -> CFString object -> code refs

Prints referencing VA + containing symbol name from LC_SYMTAB.
"""
import bisect
import pathlib
import struct
import sys

BASE = 0x100000000


def parse(path):
    raw = pathlib.Path(path).read_bytes()
    ncmds = struct.unpack_from("<I", raw, 16)[0]
    off = 32
    st = None
    segs = []
    for _ in range(ncmds):
        c, s = struct.unpack_from("<II", raw, off)
        if c == 2:
            st = struct.unpack_from("<IIII", raw, off + 8)
        if c == 0x19:
            name = raw[off + 8:off + 24].rstrip(b"\x00").decode()
            va, vs, fo, fs = struct.unpack_from("<QQQQ", raw, off + 24)
            segs.append((name, va, vs, fo, fs))
        off += s
    return raw, segs, st


def load_syms(raw, st):
    so, ns, stro, _ = st
    syms = []
    for k in range(ns):
        sx, nt, sec, desc, nv = struct.unpack_from("<IBBHQ", raw, so + k * 16)
        if not nv or (nt & 0xE0):
            continue
        e = raw.find(b"\x00", stro + sx)
        syms.append((nv, raw[stro + sx:e].decode("utf-8", "replace")))
    syms.sort()
    return syms


def containing(syms, addrs, va):
    j = bisect.bisect_right(addrs, va) - 1
    if j < 0:
        return "?"
    return f"{syms[j][1]}+{va - syms[j][0]:#x}"


def text_range(segs):
    t = next(s for s in segs if s[0] == "__TEXT")
    return t[3], t[3] + t[4]


def scan_code(raw, segs):
    tstart, tend = text_range(segs)
    return tstart, tend


def slot_xrefs(raw, segs, target):
    tstart, tend = scan_code(raw, segs)
    hits = []
    for o in range(tstart, tend - 16, 4):
        w = struct.unpack_from("<I", raw, o)[0]
        if (w & 0x9F000000) != 0x90000000:
            continue
        va = BASE + o
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= 1 << 21
        page = (va & ~0xFFF) + (imm << 12)
        for d in range(1, 5):
            o2 = o + d * 4
            w2 = struct.unpack_from("<I", raw, o2)[0]
            # LDR (unsigned imm): 1111 1001 01 imm12 Rn Rt
            if (w2 & 0xFFC00000) == 0xF9400000:
                imm12 = (w2 >> 10) & 0xFFF
                if w2 & 0x400000:  # vector
                    continue
                if page + imm12 * 8 == target:
                    hits.append(va)
                    break
            # ADD imm
            if (w2 & 0xFF800000) == 0x91000000:
                imm12 = (w2 >> 10) & 0xFFF
                if (w2 >> 22) & 3:
                    imm12 <<= 12
                if page + imm12 == target:
                    hits.append((va, o2))
                    break
    return hits


def call_xrefs(raw, segs, target):
    tstart, tend = scan_code(raw, segs)
    hits = []
    for o in range(tstart, tend - 4, 4):
        w = struct.unpack_from("<I", raw, o)[0]
        if (w & 0xFC000000) == 0x94000000:  # BL
            imm = w & 0x03FFFFFF
            if imm & 0x02000000:
                imm -= 1 << 26
            va = BASE + o
            if va + imm * 4 == target:
                hits.append(va)
        elif (w & 0xFC000000) == 0x14000000:  # B
            imm = w & 0x03FFFFFF
            if imm & 0x02000000:
                imm -= 1 << 26
            va = BASE + o
            if va + imm * 4 == target:
                hits.append(va)
    return hits


def main():
    path, mode = sys.argv[1], sys.argv[2]
    raw, segs, st = parse(path)
    syms = load_syms(raw, st)
    addrs = [a for a, _ in syms]

    if mode == "slot":
        target = int(sys.argv[3], 0)
        hits = slot_xrefs(raw, segs, target)
    elif mode == "call":
        target = int(sys.argv[3], 0)
        hits = call_xrefs(raw, segs, target)
    else:
        raise SystemExit("bad mode")

    print(f"{len(hits)} hits")
    for h in hits:
        if isinstance(h, tuple):
            va, insn = h
            print(hex(va), containing(syms, addrs, va), f"(add@{insn:#x})")
        else:
            print(hex(h), containing(syms, addrs, h))


if __name__ == "__main__":
    main()
