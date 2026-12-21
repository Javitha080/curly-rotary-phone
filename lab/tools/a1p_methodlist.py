#!/usr/bin/env python3
"""Parse ObjC protocol/class method lists (relative lists pointing at selrefs)."""
from __future__ import annotations

import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M
import a1p_funcs as A
from fixups2 import Fixups

BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"


def cstr(m: M.MachO, va: int, n: int = 300) -> str | None:
    b = m.read(va, n)
    if not b:
        return None
    e = b.find(b"\x00")
    if e <= 0:
        return None
    try:
        s = b[:e].decode("utf-8")
    except UnicodeDecodeError:
        return None
    if not all(32 <= ord(c) < 127 for c in s):
        return None
    return s


def resolve_name(m: M.MachO, fx: Fixups, nva: int) -> str | None:
    s = cstr(m, nva, 300)
    if s and len(s) > 3:
        return s
    raw = m.read(nva, 8)
    if not raw or len(raw) < 8:
        return None
    q = struct.unpack("<Q", raw)[0]
    # try chained fixup decode variants
    cands = []
    if (q >> 63) & 1:
        cands.append(0x100000000 + (q & 0xFFFFFFFF))
    if not ((q >> 63) & 1):
        cands.append(0x100000000 + (q & 0x7FFFFFFFFFF))
        cands.append(0x100000000 + (q & 0xFFFFFFFFF))
    for c in cands:
        s = cstr(m, c, 300)
        if s and len(s) > 2 and all(32 <= ord(ch) < 127 for ch in s):
            return s
    return None


def parse_method_list(m: M.MachO, fx: Fixups, va: int, rel: bool = True):
    hdr = m.read(va, 8)
    if not hdr:
        return []
    entsize_flags, count = struct.unpack("<II", hdr)
    entsize = entsize_flags & 0xFFFF
    isrel = bool(entsize_flags & 0x80000000) or rel
    out = []
    if isrel:
        p = va + 8
        es = 12
        for i in range(count):
            e = m.read(p, 12)
            if not e:
                break
            noff, toff, impoff = struct.unpack("<iii", e)
            nva = p + noff
            s = resolve_name(m, fx, nva)
            imp = p + impoff if impoff else None
            out.append((s, p, nva, imp))
            p += es
    else:
        p = va + 8
        es = entsize or 24
        for i in range(count):
            e = m.read(p, es)
            if not e or len(e) < 16:
                break
            nptr, tptr = struct.unpack("<QQ", e[:16])
            s = resolve_name(m, fx, nptr)
            out.append((s, p, nptr, None))
            p += es
    return out


def main():
    label = sys.argv[1]
    va = int(sys.argv[2], 16)
    if label == "24":
        path = A.BIN24
    else:
        path = BIN27
    m = M.MachO(path)
    fx = Fixups(path)
    rows = parse_method_list(m, fx, va)
    print(f"== {label} method list {va:#x}: {len(rows)} methods")
    for s, p, nva, imp in rows:
        print(f"  {p:#x}  {s}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
