"""Decode the _mbdz5ztWyQD dispatch table properly (arm64e chained fixups).

Layout for DYLD_CHAINED_PTR_ARM64E:
  bit 63 auth, bit 62 bind.
  auth rebase: target:32 [0..31], diversity:16 [32..47], addrDiv:1 [48],
               key:2 [49..50], next:11 [51..61]
  auth bind:   ordinal:16 [0..15], zero:16, diversity:16 [32..47], addrDiv:1,
               key:2, next:11
  plain rebase: target:43, high8:8, next:11, bind:1, auth:1

Auth rebase targets are offsets from the image base (0x100000000 here).
Bind entries index the imports table.
"""
from __future__ import annotations

import pathlib
import struct
import sys

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
TABLE_VA = 0x1003E7808
COUNT = 256
IMAGE_BASE = 0x100000000


def load():
    b = BIN.read_bytes()
    ncmds = struct.unpack_from("<I", b, 16)[0]
    off = 32
    segs = []
    fix = None
    for _ in range(ncmds):
        cmd, size = struct.unpack_from("<II", b, off)
        if cmd == 0x19:
            name = b[off + 8 : off + 24].rstrip(b"\x00").decode()
            vm, vs, fo, fs = struct.unpack_from("<QQQQ", b, off + 24)
            segs.append((name, vm, fo, fs))
        elif cmd == 0x80000034:
            fix = struct.unpack_from("<II", b, off + 8)
        off += size
    return b, segs, fix


def va2off(segs, va):
    for _n, vm, fo, fs in segs:
        if vm <= va < vm + fs:
            return fo + (va - vm)
    raise KeyError(hex(va))


def parse_fixups(b, dataoff):
    _v, starts_off, imports_off, symbols_off, imports_count, ifmt, sfmt = struct.unpack_from(
        "<IIIIIII", b, dataoff
    )
    starts = dataoff + starts_off
    seg_count = struct.unpack_from("<I", b, starts)[0]
    seg_offsets = struct.unpack_from(f"<{seg_count}I", b, starts + 4)
    metas = []
    for so in seg_offsets:
        if not so:
            metas.append(None)
            continue
        p = starts + so
        size, page_size, ptr_format, seg_offset, max_valid, page_count = struct.unpack_from(
            "<IHHQIH", b, p
        )
        pages = struct.unpack_from(f"<{page_count}H", b, p + 22)
        metas.append({"ptr_format": ptr_format, "seg_offset": seg_offset, "pages": pages, "page_size": page_size})
    # imports
    pool = b[dataoff + symbols_off :]
    if sfmt == 1:
        import zlib
        pool = zlib.decompress(pool)
    imports = []
    for i in range(imports_count):
        if ifmt == 1:
            v = struct.unpack_from("<I", b, dataoff + imports_off + i * 4)[0]
            name_off = v >> 9
        else:
            v = struct.unpack_from("<Q", b, dataoff + imports_off + i * 8)[0]
            name_off = v >> 9
        end = pool.find(b"\x00", name_off)
        imports.append(pool[name_off:end].decode("utf-8", "replace"))
    return metas, imports


def symtab(b, segs):
    ncmds = struct.unpack_from("<I", b, 16)[0]
    off = 32
    st = None
    for _ in range(ncmds):
        cmd, size = struct.unpack_from("<II", b, off)
        if cmd == 2:
            st = struct.unpack_from("<IIII", b, off + 8)
        off += size
    symoff, nsyms, stroff, _ = st
    names = []
    for k in range(nsyms):
        strx, ntype, _ns, _nd, nval = struct.unpack_from("<IBBHQ", b, symoff + k * 16)
        if not (ntype & 0xE) or not nval:
            continue
        end = b.find(b"\x00", stroff + strx)
        names.append((nval, b[stroff + strx : end].decode("utf-8", "replace")))
    names.sort()
    return names


def nearest(names, addr):
    import bisect
    i = bisect.bisect_right([n[0] for n in names], addr)
    if i == 0:
        return None, 0
    va, nm = names[i - 1]
    return nm, addr - va


def decode(v):
    auth = (v >> 63) & 1
    bind = (v >> 62) & 1
    if bind and auth:
        ordinal = v & 0xFFFF
        return ("authbind", ordinal, 0)
    if bind:
        ordinal = v & 0xFFFF
        addend = (v >> 32) & 0x7FFFF
        return ("bind", ordinal, addend)
    if auth:
        target = v & 0xFFFFFFFF
        return ("authrebase", target, 0)
    target = v & 0x7FFFFFFFFFF
    high8 = (v >> 43) & 0xFF
    return ("rebase", target, high8)


def main():
    b, segs, fix = load()
    metas, imports = parse_fixups(b, fix[0])
    names = symtab(b, segs)
    idx = next(i for i, s in enumerate(segs) if s[0] == "__DATA_CONST")
    print(f"__DATA_CONST ptr_format={metas[idx]['ptr_format']} pages={len(metas[idx]['pages'])}")
    print(f"imports={len(imports)}")
    foff = va2off(segs, TABLE_VA)
    buckets = {}
    for i in range(COUNT):
        v = struct.unpack_from("<Q", b, foff + i * 8)[0]
        kind, a, c = decode(v)
        if kind.endswith("bind"):
            tgt = f"IMPORT[{a}] {imports[a] if a < len(imports) else '?'}"
            key = tgt
        else:
            addr = IMAGE_BASE + a
            nm, d = nearest(names, addr)
            key = f"{nm or '?'}+{d:#x} @ {addr:#x}"
            if d == 0:
                key = f"{nm or '?'} @ {addr:#x}"
        buckets.setdefault(key, []).append(i)
    for key in sorted(buckets, key=lambda k: buckets[k][0]):
        idxs = buckets[key]
        print(f"  {idxs[0]:3d}..{idxs[-1]:3d} n={len(idxs):3d}  {key}")
    print("--- head ---")
    for i in range(24):
        v = struct.unpack_from("<Q", b, foff + i * 8)[0]
        kind, a, c = decode(v)
        if kind.endswith("bind"):
            extra = imports[a] if a < len(imports) else "?"
        else:
            addr = IMAGE_BASE + a
            nm, d = nearest(names, addr)
            extra = f"{nm or '?'}+{d:#x}"
        print(f"  [{i:3d}] {v:#018x} {kind:10s} {a:#x} -> {extra}")
    # what covers the 0x1002a0000 region?
    print("--- symbols near 0x1002a0000 ---")
    for va, nm in names:
        if 0x100280000 <= va <= 0x1002c0000:
            print(f"  {va:#x} {nm}")


if __name__ == "__main__":
    sys.exit(main())
