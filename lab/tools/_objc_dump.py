"""Dump selectors for restored_external classes + categories (debug aid)."""
import pathlib
import struct
import sys

import lief

BIN = pathlib.Path(r"lab/pulled/ramdisk/usr/local/bin/restored_external")
b = lief.parse(str(BIN))
data = BIN.read_bytes()
base = b.imagebase
secs = {s.name: s for s in b.sections}


def off_of(va):
    for s in b.sections:
        if s.virtual_address <= va < s.virtual_address + s.size:
            return s.offset + (va - s.virtual_address)
    return None


def u32(va):
    o = off_of(va)
    return struct.unpack_from("<I", data, o)[0] if o is not None and o + 4 <= len(data) else None


def u64(va):
    o = off_of(va)
    return struct.unpack_from("<Q", data, o)[0] if o is not None and o + 8 <= len(data) else None


def cstr(va):
    o = off_of(va)
    if o is None:
        return f"<bad {va:#x}>"
    return data[o:data.find(b"\x00", o)].decode("utf-8", "replace")


def fix(p):
    return (p & 0xFFFFFFFF) + base


def sel_list(ml):
    flags = u32(ml)
    count = u32(ml + 4)
    out = []
    if flags is None or count is None or count > 5000:
        return out
    entry = ml + 8
    for j in range(count):
        if flags & 0x80000000:
            o = off_of(entry + j * 12)
            if o is None:
                continue
            name_off = struct.unpack_from("<i", data, o)[0]
            out.append(cstr(entry + j * 12 + name_off))
        else:
            sp = u64(entry + j * 24)
            if sp:
                out.append(cstr(fix(sp)))
    return out


target = "WKMSRequest"
for secname, kind in (("__objc_classlist", "class"), ("__objc_catlist", "category")):
    sec = secs.get(secname)
    if sec is None:
        continue
    raw = data[sec.offset: sec.offset + sec.size]
    for i in range(0, len(raw) - 7, 8):
        va = fix(struct.unpack_from("<Q", raw, i)[0])
        if kind == "class":
            ro = fix(u64(va + 0x20) or 0)
            name = cstr(fix(u64(ro + 0x18) or 0))
            mlist = u64(ro + 0x20)
        else:
            name = cstr(fix(u64(va) or 0))
            mlist = u64(va + 0x10)
        sels = sel_list(fix(mlist)) if mlist else []
        if name == target or any("WKMS" in s or "unwrap" in s for s in sels):
            print(f"{kind} {name}: {len(sels)} methods")
            for s in sels:
                print("   ", s)
        if kind == "category" and name and i < 80:
            print(f"cat {name}: {len(sels)}")
