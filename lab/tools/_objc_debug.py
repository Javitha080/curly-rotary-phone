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


def u64(va):
    o = off_of(va)
    if o is None or o + 8 > len(data):
        return None
    return struct.unpack_from("<Q", data, o)[0]


def cstr(va):
    o = off_of(va)
    if o is None:
        return "<bad>"
    return data[o:data.find(b"\x00", o)].decode("utf-8", "replace")


def fix(p):
    low = p & 0x7FFFFFFFFFF
    return low + base if low < base else low


cl = secs["__objc_classlist"]
raw = data[cl.offset: cl.offset + cl.size]
print("bytes", len(raw), "base", hex(base))
for i in range(0, 8 * 6, 8):
    p = struct.unpack_from("<Q", raw, i)[0]
    va = fix(p)
    rop = u64(va + 0x20)
    out = f"p={p:#x} va={va:#x} ro={rop and hex(rop)}"
    if rop:
        ro = fix(rop)
        np = u64(ro + 0x18)
        mp = u64(ro + 0x20)
        out += f" name={cstr(np) if np else None} meth={mp and hex(mp)}"
        if mp:
            ml = fix(mp)
            o = off_of(ml)
            fl = struct.unpack_from("<I", data, o)[0]
            ct = struct.unpack_from("<I", data, o + 4)[0]
            out += f" mflags={fl:#x} n={ct}"
    print(out)
