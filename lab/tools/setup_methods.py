#!/usr/bin/env python3
"""Map Objective-C IMPs to Class/selector for Setup.app (instance + class methods).

Same walk as objc_methods.py (24B156 mobileactivationd), pointed at Setup.app.

    python lab/tools/setup_methods.py
"""
from __future__ import annotations

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M

HERE = os.path.dirname(os.path.abspath(__file__))
BIN = os.path.join(HERE, "..", "..", "analysis", "rootfs_extract", "Applications",
                   "Setup.app", "Setup")
OUT = os.path.join(HERE, "..", "analysis", "setup_methods.json")
BASE = 0x100000000


def u64(m, a):
    b = m.read(a, 8)
    if not b or len(b) < 8:
        return None
    return struct.unpack("<Q", b)[0]


def u32(m, a):
    b = m.read(a, 4)
    if not b or len(b) < 4:
        return None
    return struct.unpack("<I", b)[0]


def i32(m, a):
    b = m.read(a, 4)
    if not b or len(b) < 4:
        return None
    return struct.unpack("<i", b)[0]


def fixptr(m, a):
    raw = u64(m, a)
    if raw is None or raw == 0:
        return None
    if (raw >> 63) & 1:
        t = raw & 0xFFFFFFFF
        return BASE + t if t else None
    if (raw >> 62) & 1:
        return None
    t = raw & 0x7FFFFFFFFFF
    return BASE + t if t else None


def cstr(m, a, n=256):
    if not a:
        return None
    b = m.read(a, n)
    if not b:
        return None
    z = b.split(b"\0")[0]
    try:
        return z.decode()
    except UnicodeDecodeError:
        return None


def read_list(m, methods, methods_out, prefix):
    ents = u32(m, methods)
    cnt = u32(m, methods + 4)
    if ents is None or cnt is None or cnt > 4000:
        return
    size = ents & 0xFFFF
    for j in range(cnt):
        e = methods + 8 + j * size
        if size == 24:
            sel = cstr(m, fixptr(m, e) or 0)
            imp = fixptr(m, e + 16)
        elif size == 12:
            name_off = i32(m, e)
            imp_off = i32(m, e + 8)
            sel_slot = (e + name_off) if name_off is not None else 0
            sel = cstr(m, fixptr(m, sel_slot) or 0) or cstr(m, sel_slot)
            imp = (e + 8 + imp_off) if imp_off is not None else None
        else:
            continue
        if sel and imp and m.vm_to_off(imp) is not None:
            methods_out[f"{imp:#x}"] = f"{prefix} {sel}"


def build():
    m = M.MachO(BIN)
    classlist = next((s for s in m.sections if s["name"] == "__objc_classlist"), None)
    if not classlist:
        raise SystemExit("no __objc_classlist")
    methods_out = {}
    classes = {}
    skipped = []
    for i in range(0, classlist["size"], 8):
        slot = classlist["addr"] + i
        cs = fixptr(m, slot)
        if not cs or m.read(cs, 40) is None:
            skipped.append((slot, "class"))
            continue
        data_slot = cs + 32
        ro = fixptr(m, data_slot)
        if not ro:
            skipped.append((slot, "ro"))
            continue
        ro &= ~7
        name = cstr(m, fixptr(m, ro + 24) or 0)
        methods = fixptr(m, ro + 32)
        if not name:
            skipped.append((slot, "name"))
            continue
        classes[name] = cs
        if methods:
            read_list(m, methods, methods_out, name)

        meta = fixptr(m, cs)
        if meta:
            mro = fixptr(m, meta + 32)
            if mro:
                mro &= ~7
                mmethods = fixptr(m, mro + 32)
                if mmethods:
                    read_list(m, mmethods, methods_out, "+" + name)

    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(OUT, "w", encoding="utf-8") as fh:
        json.dump({"methods": methods_out,
                   "classes": {k: f"{v:#x}" for k, v in classes.items()}}, fh)
    print(f"methods={len(methods_out)} classes={len(classes)} skipped={len(skipped)}")
    return methods_out


if __name__ == "__main__":
    build()
