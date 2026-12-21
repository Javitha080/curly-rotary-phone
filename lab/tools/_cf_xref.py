"""Find code xrefs to a CFString constant in a Mach-O.

Usage: python _cf_xref.py <binary> <string> [--max N]

Locates the cstring, finds the __DATA_CONST CFString object that points at it
(ptr field = 0x100000000 | file offset), then scans __TEXT for ADRP+ADD pairs
that materialise the object address.  Prints xref VA and containing symbol.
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
    secs = {}
    for _ in range(ncmds):
        c, s = struct.unpack_from("<II", raw, off)
        if c == 2:
            st = struct.unpack_from("<IIII", raw, off + 8)
        if c == 0x19:
            name = raw[off + 8:off + 24].rstrip(b"\x00").decode()
            va, vs, fo, fs = struct.unpack_from("<QQQQ", raw, off + 24)
            nsect = struct.unpack_from("<I", raw, off + 64)[0]
            segs.append((name, va, vs, fo, fs))
            p = off + 72
            for _k in range(nsect):
                sn = raw[p:p + 16].rstrip(b"\x00").decode()
                addr, size, sfo = struct.unpack_from("<QQI", raw, p + 32)
                secs[sn] = (addr, size, sfo)
                p += 80
        off += s
    return raw, segs, secs, st


def main():
    path = sys.argv[1]
    needle = sys.argv[2].encode()
    raw, segs, secs, st = parse(path)

    def off_of(va):
        for _n, sva, svs, fo, fs in segs:
            if sva <= va < sva + max(svs, fs):
                return fo + (va - sva)
        return None

    cstr_va = None
    i = raw.find(needle + b"\x00")
    while i >= 0:
        cstr_va = BASE + i
        # require it to be a standalone cstring in __TEXT, not inside another
        prev = raw[i - 1] if i else 0
        if prev == 0 or not (32 <= prev < 127):
            break
        i = raw.find(needle + b"\x00", i + 1)
    if cstr_va is None:
        raise SystemExit("string not found")
    print("cstring", hex(cstr_va))

    # find CFString objects: scan __DATA_CONST for ptr == 0x100000000|off
    dc = secs.get("__const", (0, 0, 0))
    # CFString objects live in __DATA_CONST,__const; scan whole segment
    dseg = next(s for s in segs if s[0] == "__DATA_CONST")
    want = (1 << 52) | (cstr_va - BASE)
    objs = []
    for o in range(dseg[3], dseg[3] + dseg[4] - 32, 8):
        if struct.unpack_from("<Q", raw, o + 16)[0] == want:
            objs.append(BASE + (o - dseg[3]) + dseg[1] - dseg[3] * 0 + (0))  # placeholder
    # simpler: object VA = segment va + (o - fileoff)
    objs = []
    for o in range(dseg[3], dseg[3] + dseg[4] - 32, 8):
        if struct.unpack_from("<Q", raw, o + 16)[0] == want:
            objs.append(dseg[1] + (o - dseg[3]))
    print("cfstring objects", [hex(x) for x in objs])
    if not objs:
        return

    # symbols for containing()
    so, ns, stro, _ = st
    syms = []
    for k in range(ns):
        sx, nt, sec, desc, nv = struct.unpack_from("<IBBHQ", raw, so + k * 16)
        if not nv:
            continue
        e = raw.find(b"\x00", stro + sx)
        syms.append((nv, raw[stro + sx:e].decode("utf-8", "replace")))
    syms.sort()
    addrs = [a for a, _ in syms]

    def containing(va):
        j = bisect.bisect_right(addrs, va) - 1
        return f"{syms[j][1]}+{va - syms[j][0]:#x}" if j >= 0 else "?"

    tseg = next(s for s in segs if s[0] == "__TEXT")
    tstart, tend = tseg[3], tseg[3] + tseg[4]
    hits = []
    for o in range(tstart, tend - 16, 4):
        w = struct.unpack_from("<I", raw, o)[0]
        if (w & 0x9F000000) != 0x90000000:  # ADRP
            continue
        va = BASE + o
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= 1 << 21
        page = (va & ~0xFFF) + (imm << 12)
        # scan next 4 instructions for ADD imm
        for d in range(1, 6):
            o2 = o + d * 4
            if o2 + 4 > tend:
                break
            w2 = struct.unpack_from("<I", raw, o2)[0]
            if (w2 & 0xFF800000) == 0x91000000:  # ADD (imm)
                imm = (w2 >> 10) & 0xFFF
                sh = (w2 >> 22) & 3
                if sh == 1:
                    imm <<= 12
                target = page + imm
                if target in objs:
                    hits.append((va, target))
                    break
    for va, tgt in hits:
        print("xref", hex(va), "->", hex(tgt), containing(va))


if __name__ == "__main__":
    main()
