#!/usr/bin/env python3
"""Recover Objective-C IMP -> -[Class selector] mapping from the 24B156 binary.

Handles absolute (entsize 24) and relative (entsize 12) method lists, plus the
arm64e chained-fixup auth-rebase form used for class_ro_t pointers in __objc_data.
Writes lab/disasm/agent2/objc_methods.json
"""
import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M

HERE = os.path.dirname(os.path.abspath(__file__))
BIN = os.path.join(HERE, "..", "pulled", "ipsw-24B156", "mobileactivationd")
OUT = os.path.join(HERE, "..", "disasm", "agent2", "objc_methods.json")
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
    """Decode a chained-fixup pointer slot. Returns vmaddr or None."""
    raw = u64(m, a)
    if raw is None or raw == 0:
        return None
    if (raw >> 63) & 1:                      # auth rebase: target in low 32
        t = raw & 0xFFFFFFFF
        return BASE + t if t else None
    if (raw >> 62) & 1:                      # bind, no file target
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
        cls = fixptr(m, slot)
        if not cls or m.read(cls, 40) is None:
            skipped.append((slot, "class"))
            continue
        data_slot = cls + 32                 # class_t.data
        ro = fixptr(m, data_slot)
        if not ro:
            skipped.append((slot, "ro"))
            continue
        ro &= ~7                              # low 3 bits are flags
        name = cstr(m, fixptr(m, ro + 24) or 0)
        methods = fixptr(m, ro + 32)
        if not name or not methods:
            skipped.append((slot, "name/methods"))
            continue
        classes[name] = cls
        ents = u32(m, methods)
        cnt = u32(m, methods + 4)
        if ents is None or cnt is None or cnt > 4000:
            continue
        size = ents & 0xFFFF
        for j in range(cnt):
            e = methods + 8 + j * size
            if size == 24:
                sel = cstr(m, fixptr(m, e) or 0)
                imp = fixptr(m, e + 16)
            elif size == 12:
                name_off = i32(m, e)
                imp_off = i32(m, e + 8)
                slot = (e + name_off) if name_off is not None else 0
                # 26/27 ld emits relative name offsets that point at a
                # __objc_selrefs slot holding a fixup to the selector string.
                sel = cstr(m, fixptr(m, slot) or 0) or cstr(m, slot)
                imp = (e + 8 + imp_off) if imp_off is not None else None
            else:
                continue
            if sel and imp and m.vm_to_off(imp) is not None:
                methods_out[f"{imp:#x}"] = f"{name} {sel}"
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(OUT, "w") as f:
        json.dump({"methods": methods_out, "classes": {k: f"{v:#x}" for k, v in classes.items()}}, f)
    print(f"methods={len(methods_out)} classes={len(classes)} skipped={len(skipped)}")
    return methods_out


if __name__ == "__main__":
    build()
