"""Inspect the WKMSRequest method list entries raw."""
import pathlib
import struct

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
    raw = data[o:data.find(b"\x00", o)]
    return raw.decode("utf-8", "replace")


def fix(p):
    return (p & 0xFFFFFFFF) + base


cl = secs["__objc_classlist"]
raw = data[cl.offset: cl.offset + cl.size]
for i in range(0, len(raw) - 7, 8):
    va = fix(struct.unpack_from("<Q", raw, i)[0])
    ro = fix(u64(va + 0x20) or 0)
    name = cstr(fix(u64(ro + 0x18) or 0))
    if name != "WKMSRequest":
        continue
    ml = fix(u64(ro + 0x20) or 0)
    flags = u32(ml)
    count = u32(ml + 4)
    print(f"class WKMSRequest at {va:#x} ro={ro:#x} ml={ml:#x} flags={flags:#x} count={count}")
    entry = ml + 8
    for j in range(count):
        o = off_of(entry + j * 12)
        name_off, types_off, imp_off = struct.unpack_from("<iii", data, o)
        sel_va = entry + j * 12 + name_off
        imp_va = entry + j * 12 + 8 + imp_off
        print(f"  [{j}] name_off={name_off} types_off={types_off} imp_off={imp_off}")
        print(f"      sel@{sel_va:#x} {cstr(sel_va)!r}  imp@{imp_va:#x}")
        print(f"      raw@sel {data[off_of(sel_va):off_of(sel_va)+24].hex()}")
    break
