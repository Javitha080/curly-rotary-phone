"""Decode the _mbdz5ztWyQD dispatch table (0x1003e7808) and identify targets.

The dispatcher indexes `[table + (0x70b + b)*8]`, so 256 pointers starting at
0x1003e7808 in __DATA_CONST.  These are arm64e chained fixups; decode them per
the dyld chained-fixup metadata in LC_DYLD_CHAINED_FIXUPS and resolve against
the symbol table.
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


def load() -> tuple[bytes, list[tuple[str, int, int, int]], tuple[int, int]]:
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
    assert fix
    return b, segs, fix


def va2off(segs, va: int) -> int:
    for _n, vm, fo, fs in segs:
        if vm <= va < vm + fs:
            return fo + (va - vm)
    raise KeyError(hex(va))


def parse_fixups(b: bytes, dataoff: int):
    version, starts_off, imports_off, symbols_off, imports_count, ifmt, sfmt = struct.unpack_from(
        "<IIIIIII", b, dataoff
    )
    starts = dataoff + starts_off
    seg_count = struct.unpack_from("<I", b, starts)[0]
    seg_offsets = struct.unpack_from(f"<{seg_count}I", b, starts + 4)
    segs = []
    for i, so in enumerate(seg_offsets):
        if not so:
            segs.append(None)
            continue
        p = starts + so
        size, page_size, ptr_format, seg_offset, max_valid, page_count = struct.unpack_from(
            "<IHHQIH", b, p
        )
        pages = struct.unpack_from(f"<{page_count}H", b, p + 22)
        segs.append(
            {
                "size": size,
                "page_size": page_size,
                "ptr_format": ptr_format,
                "seg_offset": seg_offset,
                "max_valid": max_valid,
                "pages": pages,
                "start_off": p,
            }
        )
    return version, segs, imports_off, symbols_off, imports_count, ifmt, sfmt


def symtab(b: bytes, segs):
    ncmds = struct.unpack_from("<I", b, 16)[0]
    off = 32
    st = None
    for _ in range(ncmds):
        cmd, size = struct.unpack_from("<II", b, off)
        if cmd == 2:
            st = struct.unpack_from("<IIII", b, off + 8)
        off += size
    symoff, nsyms, stroff, strsize = st
    names = []
    for k in range(nsyms):
        strx, ntype, nsect, ndesc, nval = struct.unpack_from("<IBBHQ", b, symoff + k * 16)
        if not (ntype & 0xE):  # N_SECT
            continue
        if not nval:
            continue
        end = b.find(b"\x00", stroff + strx)
        name = b[stroff + strx : end].decode("utf-8", "replace")
        names.append((nval, name))
    names.sort()
    return names


def nearest(names, addr: int):
    lo, hi = 0, len(names)
    while lo < hi:
        mid = (lo + hi) // 2
        if names[mid][0] <= addr:
            lo = mid + 1
        else:
            hi = mid
    if lo == 0:
        return None, addr
    va, nm = names[lo - 1]
    return nm, addr - va


def decode_arm64e(v: int, base: int = IMAGE_BASE):
    target = v & 0x7FFFFFFFFFF
    if target & (1 << 42):
        target -= 1 << 43
    return base + target


def decode_64(v: int):
    target = v & 0xFFFFFFFFF
    high8 = (v >> 36) & 0xFF
    return (high8 << 56) | target


def decode_64_offset(v: int):
    target = v & 0xFFFFFFFFF
    high8 = (v >> 36) & 0xFF
    if target & (1 << 35):
        target -= 1 << 36
    return IMAGE_BASE + target


def main() -> int:
    b, segs, fix = load()
    version, fsegs, imports_off, symbols_off, imports_count, ifmt, sfmt = parse_fixups(b, fix[0])
    names = symtab(b, segs)

    # segment index for __DATA_CONST
    idx = next(i for i, s in enumerate(segs) if s[0] == "__DATA_CONST")
    meta = fsegs[idx]
    print(f"fixups version={version} ptr_format={meta['ptr_format']} page_size={meta['page_size']:#x}")
    print(f"seg_offset={meta['seg_offset']:#x} max_valid={meta['max_valid']:#x} pages={len(meta['pages'])}")
    fmt = meta["ptr_format"]
    decoders = {
        9: ("ARM64E", decode_arm64e),
        6: ("PTR_64", decode_64),
        7: ("PTR_64_OFFSET", decode_64_offset),
        12: ("ARM64E_USERLAND", decode_arm64e),
        13: ("ARM64E_USERLAND24", decode_arm64e),
    }
    label, dec = decoders.get(fmt, ("UNKNOWN", decode_arm64e))
    print(f"decoder={label}")

    foff = va2off(segs, TABLE_VA)
    seen = {}
    for i in range(COUNT):
        v = struct.unpack_from("<Q", b, foff + i * 8)[0]
        if not v:
            continue
        tgt = dec(v)
        nm, delta = nearest(names, tgt)
        seen.setdefault((nm, delta), []).append(i)
    print(f"nonzero={sum(len(v) for v in seen.values())} distinct={len(seen)}")
    for (nm, delta), idxs in sorted(seen.items(), key=lambda kv: kv[1][0]):
        print(f"  idx {idxs[0]:3d}..{idxs[-1]:3d} n={len(idxs):3d} -> {nm or '?'}+{delta:#x}")

    # also print raw first 16 entries and the global fn pointer at 0x1003e4360
    print("raw table head:")
    for i in range(16):
        v = struct.unpack_from("<Q", b, foff + i * 8)[0]
        print(f"  [{i:3d}] {v:#018x} -> {dec(v):#x}")
    gp = struct.unpack_from("<Q", b, va2off(segs, 0x1003E4360))[0]
    print(f"glob@0x1003e4360 raw={gp:#018x} -> {dec(gp):#x} {nearest(names, dec(gp))}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
