"""Resolve an ObjC class method IMP by parsing classlist/method lists.

Usage: python objc_imp.py ClassName methodName [more methods...]
Decodes chained-fixup PTR_64 pointers (offset from image base 0x100000000).
"""
from __future__ import annotations

import pathlib
import struct
import sys

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156"
                   r"\24B156__iPhone13,2\usr\libexec\mobileactivationd")
RAW = BIN.read_bytes()
IMAGE_BASE = 0x100000000


def sections() -> list[tuple[str, int, int, int]]:
    """(name, va, size, fileoff) for every section."""
    ncmds = struct.unpack_from("<I", RAW, 16)[0]
    off = 32
    out = []
    for _ in range(ncmds):
        cmd, sz = struct.unpack_from("<II", RAW, off)
        if cmd == 0x19:
            nsec = struct.unpack_from("<I", RAW, off + 64)[0]
            so = off + 72
            segname = RAW[off + 8:off + 24].split(b"\x00")[0].decode()
            for _s in range(nsec):
                sn = RAW[so:so + 16].split(b"\x00")[0].decode()
                addr, size = struct.unpack_from("<QQ", RAW, so + 32)
                foff = struct.unpack_from("<I", RAW, so + 48)[0]
                out.append((f"{segname}.{sn}", addr, size, foff))
                so += 80
        off += sz
    return out


SECS = sections()
BY_NAME = {n: (va, sz, fo) for n, va, sz, fo in SECS}


def va2off(va: int) -> int | None:
    for _n, v, sz, fo in SECS:
        if v <= va < v + sz:
            return fo + (va - v)
    return None


def ru64(va: int) -> int:
    o = va2off(va)
    if o is None:
        raise ValueError(f"va {va:#x} not in file")
    return struct.unpack_from("<Q", RAW, o)[0]


def rstr(va: int) -> str:
    o = va2off(va)
    e = RAW.find(b"\x00", o)
    return RAW[o:e].decode("utf-8", "replace")


def decode_ptr(v: int) -> int:
    """Chained-fixup pointer -> preferred VA.

    - auth rebase (bit63=1, bit62=0): 32-bit offset from image base
    - bind (bit62=1): returns 0 (imported, not resolvable statically here)
    - plain rebase: low31/high19 (PTR_64) or low36/high8 (arm64e) — both
      collapse to the same value for this binary (all offsets < 0x500000)
    """
    auth = (v >> 63) & 1
    bind = (v >> 62) & 1
    if v == 0 or bind:
        return 0
    if auth:
        return IMAGE_BASE + (v & 0xFFFFFFFF)
    low = v & 0x7FFFFFFF
    cands = {low,
             (((v >> 31) & 0x7FFFF) << 31) | low,
             (((v >> 36) & 0xFF) << 36) | low}
    for c in cands:
        if c < 0x500000:
            return IMAGE_BASE + c
    return IMAGE_BASE + low


def read_ptr(va: int) -> int:
    return decode_ptr(ru64(va))


def methods(class_va: int) -> list[tuple[str, int]]:
    """Return [(selname, imp)] for a class's instance+class method lists."""
    data = read_ptr(class_va + 32) & ~3
    # class_ro_t: flags u32, instanceStart u32, instanceSize u32, reserved u32,
    # ivarLayout, name, baseMethods, baseProtocols, ivars, weakIvarLayout, ...
    ro_name = read_ptr(data + 24)
    out = []
    for ml_off in (32, 40):  # baseMethods; also try meta class list later
        ml = read_ptr(data + ml_off)
        if ml == 0:
            continue
        entsize_flags, count = struct.unpack_from("<II", RAW, va2off(ml))
        rel = bool(entsize_flags & 0x80000000)
        esz = entsize_flags & 0xFFFF
        if esz == 0:
            esz = 12 if rel else 24
        base = ml + 8
        for i in range(count):
            e = base + i * esz
            try:
                if rel:
                    name_rel, _types_rel, imp_rel = struct.unpack_from("<iii", RAW, va2off(e))
                    sel_va = read_ptr(e + name_rel)   # selref slot -> methname
                    # imp RelativePointer is relative to the imp FIELD (e+8)
                    imp_va = (e + 8 + imp_rel) & ~3
                    out.append((rstr(sel_va), imp_va))
                else:
                    sel_va = read_ptr(e)
                    imp_va = read_ptr(e + 16)
                    out.append((rstr(sel_va), imp_va))
            except Exception:  # noqa: BLE001
                pass
    # meta class (class method list)
    isa = read_ptr(class_va)
    if isa:
        mdata = read_ptr(isa + 32) & ~3
        ml = read_ptr(mdata + 32)
        if ml:
            entsize_flags, count = struct.unpack_from("<II", RAW, va2off(ml))
            esz = (entsize_flags & 0xFFFF) or 24
            for i in range(count):
                e = ml + 8 + i * esz
                try:
                    out.append((rstr(read_ptr(e)), read_ptr(e + 16)))
                except Exception:  # noqa: BLE001
                    pass
    _ = ro_name
    return out


def find_class(name: str) -> int | None:
    va, sz, fo = BY_NAME["__DATA_CONST.__objc_classlist"]
    for i in range(sz // 8):
        cls = read_ptr(va + i * 8)
        try:
            ro = read_ptr(cls + 32) & ~3
            cname = rstr(read_ptr(ro + 24))
        except Exception:  # noqa: BLE001
            continue
        if cname == name:
            return cls
    return None


def main() -> int:
    if len(sys.argv) < 2:
        print(__doc__)
        return 2
    cls_name, *want = sys.argv[1:]
    cls = find_class(cls_name)
    if cls is None:
        print(f"class {cls_name} not found")
        return 1
    print(f"class {cls_name} @ {cls:#x}")
    meths = methods(cls)
    for sel, imp in meths:
        if not want or any(w.lower() in sel.lower() for w in want):
            print(f"  -[{cls_name} {sel}] = {imp:#x}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
