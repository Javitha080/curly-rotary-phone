"""Decode the constant array at 0x1003fa608: parse each 0x18-strided object (isa,len,ptr) and read string bytes."""
import struct

import qdis


def seg_of(va):
    for name, vm, vs, fo, fs in qdis.SEG:
        if vm <= va < vm + fs:
            return name, vm, fo, fs
    return None


def read_cstr(va):
    s = seg_of(va)
    if not s:
        return None
    name, vm, fo, fs = s
    off = fo + (va - vm)
    data = qdis.RAW[off:off + 0x200]
    z = data.find(b"\x00")
    if z <= 0:
        return None
    try:
        return data[:z].decode("utf-8")
    except UnicodeDecodeError:
        return None


base = 0x1003fa5a0
s = seg_of(base)
name, vm, fo, fs = s
raw = qdis.RAW[fo:fo + 0x180]
for i in range(0, 0x180, 8):
    print("0x%x: 0x%016x" % (base + i, struct.unpack_from("<Q", raw, i)[0]))

print("\n-- 0x18-stride objects (isa,len,ptr) --")
for ob in range(0x1003fa5c0, 0x1003fa6c0, 0x18):
    s = seg_of(ob)
    if not s:
        continue
    _, vm, fo, fs = s
    off = fo + (ob - vm)
    isa, ln, ptr = struct.unpack_from("<QQQ", qdis.RAW, off)
    target = ptr & 0xffffffffffff
    txt = read_cstr(target) if 0 < ln < 0x100 else None
    print("obj@0x%x isa=0x%x len=%d ptr=0x%x -> %r" % (ob, isa, ln, ptr, txt))
