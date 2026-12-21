"""Resolve __DATA_CONST slots in mobileactivationd to CFString values / blocks."""
from __future__ import annotations

import struct
import sys
import pathlib

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RAW = pathlib.Path(BIN).read_bytes()
BASE = 0x100000000
MASK51 = (1 << 51) - 1
MASK52 = (1 << 52) - 1


def cstr(off: int) -> str:
    e = RAW.find(b"\x00", off)
    return RAW[off:e].decode("utf-8", "replace")


def cfstring_at(va: int):
    off = va - BASE
    if not (0 <= off < len(RAW) - 32):
        return None
    isa, flags, ptr, length = struct.unpack_from("<QQQQ", RAW, off)
    if not (flags & 0x7C8) or length > 4096:
        return None
    stroff = ptr & MASK52
    if stroff >= len(RAW):
        return None
    s = RAW[stroff:stroff + length]
    if len(s) != length:
        return None
    try:
        return s.decode("utf-8")
    except UnicodeDecodeError:
        return None


def resolve_slot(va: int):
    off = va - BASE
    raw = struct.unpack_from("<Q", RAW, off)[0]
    cands = []
    for shift in (51, 52):
        t = raw & ((1 << shift) - 1)
        if BASE <= BASE + t < BASE + len(RAW):
            cands.append(BASE + t)
    cands.append(raw)
    for cand in cands:
        s = cfstring_at(cand)
        if s is not None:
            return raw, cand, s
    return raw, None, None


if __name__ == "__main__":
    slots = [int(x, 16) for x in sys.argv[1:]]
    for va in slots:
        raw, cand, s = resolve_slot(va)
        print("0x%x raw=0x%016x cand=%s str=%r" % (va, raw, hex(cand) if cand else None, s))
