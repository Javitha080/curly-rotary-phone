"""Dump ObjC class method lists (relative or absolute) from a Mach-O, resolving IMPs via symtab."""
import pathlib, struct, bisect, sys

BIN = sys.argv[1] if len(sys.argv) > 1 else r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
TARGET = sys.argv[2] if len(sys.argv) > 2 else "DeviceType"
RAW = pathlib.Path(BIN).read_bytes()
BASE = 0x100000000

ncmds = struct.unpack_from("<I", RAW, 16)[0]
off = 32
st = None
segs = []
secs = {}
for _ in range(ncmds):
    c, s = struct.unpack_from("<II", RAW, off)
    if c == 2:
        st = struct.unpack_from("<IIII", RAW, off + 8)
    if c == 0x19:
        name = RAW[off + 8:off + 24].rstrip(b"\x00").decode()
        va, vs, fo, fs = struct.unpack_from("<QQQQ", RAW, off + 24)
        nsect = struct.unpack_from("<I", RAW, off + 64)[0]
        segs.append((name, va, vs, fo, fs))
        p = off + 72
        for _k in range(nsect):
            sn = RAW[p:p + 16].rstrip(b"\x00").decode()
            sg = RAW[p + 16:p + 32].rstrip(b"\x00").decode()
            addr, size, sfo = struct.unpack_from("<QQI", RAW, p + 32)
            secs[sn] = (addr, size, sfo, sg)
            p += 80
    off += s

so, ns, stro, _ = st
syms = []
for k in range(ns):
    sx, nt, sec, desc, nv = struct.unpack_from("<IBBHQ", RAW, so + k * 16)
    if not nv:
        continue
    e = RAW.find(b"\x00", stro + sx)
    n = RAW[stro + sx:e].decode("utf-8", "replace")
    syms.append((nv, n))
syms.sort()
addrs = [a for a, _ in syms]


def containing(va):
    i = bisect.bisect_right(addrs, va) - 1
    return f"{syms[i][1]}+{va - syms[i][0]:#x}" if i >= 0 else "?"


def off_of(va):
    for _name, sva, svs, fo, fs in segs:
        if sva <= va < sva + max(svs, fs):
            return fo + (va - sva)
    return None


def u32(va):
    o = off_of(va)
    if o is None or o + 4 > len(RAW):
        return None
    return struct.unpack_from("<I", RAW, o)[0]


def u64(va):
    o = off_of(va)
    if o is None or o + 8 > len(RAW):
        return None
    return struct.unpack_from("<Q", RAW, o)[0]


def cstr(va):
    o = off_of(va)
    if o is None:
        return f"<bad {va:#x}>"
    e = RAW.find(b"\x00", o)
    return RAW[o:e].decode("utf-8", "replace")


def fixp(p):
    return (p & 0xFFFFFFFF) + BASE


cl = secs.get("__objc_classlist")
if cl is None:
    raise SystemExit("no __objc_classlist")
addr, size, sfo, sg = cl
raw = RAW[sfo:sfo + size]
for i in range(0, len(raw) - 7, 8):
    try:
        va = fixp(struct.unpack_from("<Q", raw, i)[0])
        ro = fixp(u64(va + 0x20) or 0)
        nm = cstr(fixp(u64(ro + 0x18) or 0))
    except Exception:
        continue
    if nm != TARGET:
        continue
    print("class", nm, hex(va), "ro", hex(ro))
    mlraw = u64(ro + 0x20) or 0
    mlv = fixp(mlraw)
    flags = u32(mlv)
    count = u32(mlv + 4)
    print("methods", hex(mlv), "flags", hex(flags), "count", count)
    ent = mlv + 8
    for j in range(count):
        if flags & 0x80000000:
            eo = off_of(ent + j * 12)
            if eo is None:
                continue
            no, to, io = struct.unpack_from("<iii", RAW, eo)
            nmv = ent + j * 12 + no
            impv = ent + j * 12 + 8 + io
            print(f"  {j:3d} {cstr(nmv):45s} imp={hex(impv)} {containing(impv)}")
        else:
            sp = u64(ent + j * 24) or 0
            ip = u64(ent + j * 24 + 16) or 0
            nmv = fixp(sp)
            impv = fixp(ip)
            print(f"  {j:3d} {cstr(nmv):45s} imp={hex(impv)} {containing(impv)}")
