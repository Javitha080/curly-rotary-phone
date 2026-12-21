"""Direct ARM64 BL-target scanner: find every `bl <va>` that lands on a target.

Unlike callers_of.py (which resolves through the symbol table and can fall back
to the wrong stub), this decodes raw BL/BLR-less immediates from __TEXT and
reports exact call sites plus the enclosing symbol.
"""
from __future__ import annotations

import struct
import sys
from pathlib import Path

BIN = Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
           r"\usr\libexec\mobileactivationd")
RAW = BIN.read_bytes()
BASE = 0x100000000


def segments():
    ncmds = struct.unpack_from("<I", RAW, 16)[0]
    off = 32
    out = []
    for _ in range(ncmds):
        c, s = struct.unpack_from("<II", RAW, off)
        if c == 0x19:
            name = RAW[off + 8:off + 24].rstrip(b"\x00").decode()
            va, vs, fo, fs = struct.unpack_from("<QQQQ", RAW, off + 24)
            out.append((name, va, vs, fo, fs))
        off += s
    return out


def symbols():
    """(va, name) from the symbol table, sorted."""
    ncmds = struct.unpack_from("<I", RAW, 16)[0]
    off = 32
    lc = None
    for _ in range(ncmds):
        c, s = struct.unpack_from("<II", RAW, off)
        if c == 2:
            lc = struct.unpack_from("<IIII", RAW, off + 8)
        off += s
    if not lc:
        return []
    symoff, nsyms, stroff, strsize = lc
    out = []
    for i in range(nsyms):
        n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from(
            "<IBBHQ", RAW, symoff + i * 16)
        if n_strx == 0:
            continue
        e = RAW.find(b"\x00", stroff + n_strx)
        name = RAW[stroff + n_strx:e].decode("utf-8", "replace")
        if name.startswith("_") and not name.startswith("__"):
            name = name[1:]
        out.append((n_value, name))
    out.sort()
    return out


SYMS = symbols()


def enclosing(va: int) -> str:
    lo, hi = 0, len(SYMS) - 1
    best = "?"
    while lo <= hi:
        mid = (lo + hi) // 2
        if SYMS[mid][0] <= va:
            best = f"{SYMS[mid][1]}+{va - SYMS[mid][0]:#x}"
            lo = mid + 1
        else:
            hi = mid - 1
    return best


def find_callers(target: int) -> list[int]:
    hits = []
    for name, va, vs, fo, fs in segments():
        if name != "__TEXT":
            continue
        chunk = RAW[fo:fo + fs]
        # BL: 100101 imm26  -> opcode 0x94000000
        for i in range(0, len(chunk) - 3, 4):
            w = struct.unpack_from("<I", chunk, i)[0]
            if (w & 0xFC000000) != 0x94000000:
                continue
            imm26 = w & 0x03FFFFFF
            if imm26 & 0x02000000:
                imm26 -= 0x04000000
            dest = va + i + imm26 * 4
            if dest == target:
                hits.append(va + i)
    return hits


if __name__ == "__main__":
    for arg in sys.argv[1:]:
        t = int(arg, 16)
        hits = find_callers(t)
        print(f"\n=== callers of {t:#x} : {len(hits)} ===")
        for h in hits:
            print(f"  {h:#x}  {enclosing(h)}")
