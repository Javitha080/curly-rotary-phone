#!/usr/bin/env python3
"""Walk __objc_catlist of Setup.app and map category methods + IMPs.

    python lab/tools/setup_categories.py [--grep name]
"""
from __future__ import annotations

import argparse
import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M

HERE = os.path.dirname(os.path.abspath(__file__))
BIN = os.path.join(HERE, "..", "..", "analysis", "rootfs_extract", "Applications",
                   "Setup.app", "Setup")
OUT = os.path.join(HERE, "..", "analysis", "setup_categories.json")
BASE = 0x100000000


def u64(m, a):
    b = m.read(a, 8)
    return struct.unpack("<Q", b)[0] if b and len(b) == 8 else None


def u32(m, a):
    b = m.read(a, 4)
    return struct.unpack("<I", b)[0] if b and len(b) == 4 else None


def i32(m, a):
    b = m.read(a, 4)
    return struct.unpack("<i", b)[0] if b and len(b) == 4 else None


def fix(m, a):
    raw = u64(m, a)
    if raw is None or raw == 0:
        return None
    t = raw & 0x7FFFFFFFFFF
    return BASE + t if t else None


def cstr(m, a, n=256):
    if not a:
        return None
    b = m.read(a, n) or b""
    s = b.split(b"\0")[0]
    try:
        return s.decode()
    except UnicodeDecodeError:
        return None


def read_methods(m, methods, out, prefix):
    ents = u32(m, methods)
    cnt = u32(m, methods + 4)
    if ents is None or cnt is None or cnt > 4000:
        return
    size = ents & 0xFFFF
    for j in range(cnt):
        e = methods + 8 + j * size
        if size == 24:
            sel = cstr(m, fix(m, e) or 0)
            imp = fix(m, e + 16)
        elif size == 12:
            name_off = i32(m, e)
            imp_off = i32(m, e + 8)
            sel = cstr(m, fix(m, (e + name_off) if name_off is not None else 0) or 0) \
                or cstr(m, (e + name_off) if name_off is not None else 0)
            imp = (e + 8 + imp_off) if imp_off is not None else None
        else:
            continue
        if sel and imp and m.vm_to_off(imp) is not None:
            out[f"{imp:#x}"] = f"{prefix} {sel}"


def main(argv) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--grep", default=None)
    args = ap.parse_args(argv[1:])
    m = M.MachO(BIN)
    catlist = next((s for s in m.sections if s["name"] == "__objc_catlist"), None)
    if not catlist:
        print("no __objc_catlist")
        return 2
    result = {}
    shown = 0
    for i in range(0, catlist["size"], 8):
        c = fix(m, catlist["addr"] + i)
        if not c or m.read(c, 48) is None:
            continue
        name = cstr(m, fix(m, c) or 0)
        cls = fix(m, c + 8)
        clsname = cstr(m, fix(m, cls + 24) or 0) if cls else None
        imeth = fix(m, c + 16)
        cmeth = fix(m, c + 24)
        cat = name or "?"
        prefix = f"{clsname or '?'}({cat})"
        if args.grep and args.grep.lower() not in prefix.lower():
            continue
        shown += 1
        print(f"{prefix}  @ {c:#x}")
        if imeth:
            read_methods(m, imeth, result, prefix)
        if cmeth:
            read_methods(m, cmeth, result, prefix + " +")
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(OUT, "w", encoding="utf-8") as fh:
        json.dump({"methods": result}, fh)
    print(f"--- {shown} categories, {len(result)} methods ---")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
