#!/usr/bin/env python3
"""Resolve GOT slots / data addresses with ObjC class/protocol/cfstring context."""
from __future__ import annotations

import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M
import fixups2 as FX
import a1p_diff as D
import a1p_funcs as A

BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"


def cstr(fx: FX.Fixups, va: int | None, n: int = 128) -> str | None:
    if va is None:
        return None
    fo = fx.va2off(va)
    if fo is None:
        return None
    e = fx.raw.find(b"\x00", fo, fo + n)
    if e < 0:
        return None
    try:
        s = fx.raw[fo:e].decode("utf-8")
    except UnicodeDecodeError:
        return None
    return s if s and all(32 <= ord(c) < 127 for c in s) else None


def objc_name(fx: FX.Fixups, va: int) -> str | None:
    """Try to read an objc class/protocol object at va and print its name."""
    fo = fx.va2off(va)
    if fo is None:
        return None
    qs = struct.unpack_from("<QQQQ", fx.raw, fo)
    out = []
    # protocol: isa, name(str), protocols, instanceMethods...
    # class: isa, superclass, cache, vtable, data(ro)
    nm = cstr(fx, qs[1], 80)
    if nm:
        out.append(f"q1={nm!r}")
    # class_ro_t: data pointer at q4 (after isa, super, cache, vtable)
    if len(qs) >= 5:
        pass
    ro = qs[4] if len(qs) > 4 else 0
    fo2 = fx.va2off(ro)
    if fo2:
        flags_name = struct.unpack_from("<II", fx.raw, fo2)
        nptr = struct.unpack_from("<Q", fx.raw, fo2 + 24)[0]
        nm2 = cstr(fx, nptr, 80)
        if nm2:
            out.append(f"ro.name={nm2!r}")
    return " ".join(out) or None


def main():
    m24, m27 = M.MachO(A.BIN24), M.MachO(BIN27)
    fx24, fx27 = FX.Fixups(A.BIN24), FX.Fixups(BIN27)
    for s in sys.argv[1:]:
        va = int(s, 16)
        print(f"=== {va:#x}")
        for tag, m, fx in (("24", m24, fx24), ("27", m27, fx27)):
            print(f"  {tag} desc: {D.describe_va(m, fx, va)}")
            sl = fx.slot(va)
            print(f"  {tag} slot: {sl}")
            if sl:
                kind = sl[0]
                if kind == "rebase":
                    tgt = sl[1]
                    print(f"    tgt desc: {D.describe_va(m, fx, tgt)}  objc: {objc_name(fx, tgt)}")
                    fo = fx.va2off(tgt)
                    if fo is not None:
                        print("    raw qwords:", [hex(x) for x in struct.unpack_from("<QQQQQQ", fx.raw, fo)])
                        q1 = struct.unpack_from("<Q", fx.raw, fo + 8)[0]
                        print("    q1 cstr:", cstr(fx, q1))
                elif kind == "bind":
                    pass
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
