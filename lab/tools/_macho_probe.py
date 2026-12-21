"""Macho segment/section + table dump probe for mobileactivationd."""
from __future__ import annotations

import bisect
import struct
import sys
import pathlib

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RAW = pathlib.Path(BIN).read_bytes()
BASE = 0x100000000

ncmds = struct.unpack_from("<I", RAW, 16)[0]
off = 32
segs = []
symtab = None
for _ in range(ncmds):
    c, s = struct.unpack_from("<II", RAW, off)
    if c == 0x19:
        name = RAW[off + 8:off + 24].rstrip(b"\x00").decode()
        vm, vs, fo, fs = struct.unpack_from("<QQQQ", RAW, off + 24)
        ns = struct.unpack_from("<I", RAW, off + 64)[0]
        segs.append((name, vm, vs, fo, fs, ns, off))
    elif c == 2:
        symtab = struct.unpack_from("<IIII", RAW, off + 8)
    off += s

print("file size 0x%x" % len(RAW))
for name, vm, vs, fo, fs, ns, so in segs:
    print("SEG %-14s vm=0x%x vs=0x%x fo=0x%x fs=0x%x nsects=%d" % (name, vm, vs, fo, fs, ns))

sections = []
for name, vm, vs, fo, fs, ns, so in segs:
    soff = so + 72
    for _j in range(ns):
        sect = RAW[soff:soff + 16].rstrip(b"\x00").decode()
        sg = RAW[soff + 16:soff + 32].rstrip(b"\x00").decode()
        addr, size, foff, align, reloff, nreloc, flags = struct.unpack_from("<QQIIIII", RAW, soff + 32)
        sections.append((sg, sect, addr, size, foff, flags))
        soff += 80

def f2v(o: int):
    for name, vm, vs, fo, fs, ns, so in segs:
        if fs and fo <= o < fo + fs:
            return vm + (o - fo)
    return None

def sec_of(va: int):
    for sg, sect, addr, size, foff, flags in sections:
        if addr <= va < addr + size:
            return sg, sect, addr, size, foff
    return None

if symtab:
    so, ns, stro, _ = symtab
    syms = []
    for k in range(ns):
        sx, nt, sec, desc, nv = struct.unpack_from("<IBBHQ", RAW, so + k * 16)
        if not nv:
            continue
        e = RAW.find(b"\x00", stro + sx)
        syms.append((nv, RAW[stro + sx:e].decode("utf-8", "replace")))
    syms.sort()
    addrs = [a for a, _ in syms]
else:
    syms = []
    addrs = []

def containing(va: int) -> str:
    i = bisect.bisect_right(addrs, va) - 1
    if i < 0:
        return "?"
    return "%s+0x%x" % (syms[i][1], va - syms[i][0])

print("\n=== sections matching init/auth/const/data ===")
for sg, sect, addr, size, foff, flags in sections:
    if any(t in sect for t in ("init", "auth", "const", "data")):
        print("%s/%-24s addr=0x%x size=0x%x file=0x%x flags=0x%x" % (sg, sect, addr, size, foff, flags))

print("\n=== pointer hits context ===")
for o in (0x41e130, 0x41e140, 0x41e160, 0x437490):
    va = f2v(o)
    sec = sec_of(va) if va else None
    print("file 0x%x -> va 0x%x sec=%s sym=%s" % (o, va, sec, containing(va) if va else "?"))
    for k in range(-4, 5):
        p = o + k * 8
        v = struct.unpack_from("<Q", RAW, p)[0]
        print("   [%+d] file 0x%x raw=0x%016x sym=%s" % (k, p, v, containing(v) if BASE <= v < BASE + 0x1000000 else ""))

print("\n=== raw 0x2ecffc refs with section ===")
pat = b"\xfc\xcf\x2e\x00"
start = 0
while True:
    i = RAW.find(pat, start)
    if i < 0:
        break
    va = f2v(i)
    print("file 0x%x va 0x%x sec=%s" % (i, va, sec_of(va) if va else None))
    start = i + 1

print("\n=== mod_init_func section dump ===")
for sg, sect, addr, size, foff, flags in sections:
    if sect == "__mod_init_func":
        print("%s/%s addr=0x%x size=0x%x file=0x%x" % (sg, sect, addr, size, foff))
        for k in range(0, size, 8):
            v = struct.unpack_from("<Q", RAW, foff + k)[0]
            print("   raw=0x%016x %s" % (v, containing(v)))
