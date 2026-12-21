"""Debug slot -> name decoding for the 7 strcmp slots in the dispatcher."""
import struct

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
data = open(BIN, "rb").read()

SLOTS = [0x1003d1550, 0x1003d1558, 0x1003d1560, 0x1003d1568, 0x1003d1570,
         0x1003d1578, 0x1003d1580, 0x1003d1588, 0x1003d1590, 0x1003d1598,
         0x1003d15a0, 0x1003d15a8, 0x1003d15b0]

def dec(raw):
    return (raw & 0xFFFFFFFFF) + 0x100000000

def cstr(va):
    o = va - 0x100000000
    if not (0 <= o < len(data) - 1):
        return None
    try:
        e = data.index(b"\x00", o)
        s = data[o:e]
        return s.decode("utf-8", "replace") if s else None
    except ValueError:
        return None

for s in SLOTS:
    o = s - 0x100000000
    raw = struct.unpack_from("<Q", data, o)[0]
    print(f"\nslot {s:#x}: raw={raw:#018x}")
    # candidate A: direct encoded cstring
    for label, va in (("dec", dec(raw)), ("plain", raw if 0x100000000 <= raw < 0x104000000 else None)):
        if va is None:
            continue
        cs = cstr(va)
        if cs and cs.isprintable() and len(cs) > 1:
            print(f"   {label} {va:#x} cstring: {cs!r}")
    # candidate B: CFString struct
    for label, sv in (("dec", dec(raw)), ("plain", raw if 0x100000000 <= raw < 0x104000000 else None)):
        if sv is None:
            continue
        so = sv - 0x100000000
        if not (0 <= so < len(data) - 24):
            continue
        q = [struct.unpack_from("<Q", data, so + i * 8)[0] for i in range(3)]
        print(f"   {label} {sv:#x} struct qwords: " + ", ".join(f"{v:#x}" for v in q))
        for i, v in enumerate(q):
            for cand in (v, dec(v)):
                if 0x100000000 <= cand < 0x100400000:
                    cs = cstr(cand)
                    if cs and cs.isprintable() and 1 < len(cs) < 80:
                        print(f"      q{i} ({cand:#x}) = {cs!r}")
