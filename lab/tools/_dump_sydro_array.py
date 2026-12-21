"""Dump the NSConstantArray at 0x1003fa608 (sydro source dirs) and NSNumber 0x1003f9e08."""
import struct

import fixups
import qdis

ARR = 0x1003fa608
for name, vm, vs, fo, fs in qdis.SEG:
    if vm <= ARR < vm + fs:
        base = fo + (ARR - vm)
        raw = qdis.RAW[base:base + 0x200]
        print("array object @0x%x:" % ARR)
        for i in range(0, 0x40, 8):
            print("  +0x%02x: 0x%016x" % (i, struct.unpack_from("<Q", raw, i)[0]))
        count = struct.unpack_from("<Q", raw, 8)[0]
        print("count(+8) =", count)
        # elements start at +0x10
        for k in range(min(count, 16)):
            eva = ARR + 0x10 + 8 * k
            s = fixups.slot(eva)
            txt = fixups.cfstring_at(eva)
            txt2 = None
            if s and s[0] == "rebase":
                txt2 = fixups.cfstring_at(s[1])
            print("  elem[%d] slot=%s cf=%r cf_target=%r" % (k, s, txt, txt2))
        break

NUM = 0x1003f9e08
for name, vm, vs, fo, fs in qdis.SEG:
    if vm <= NUM < vm + fs:
        base = fo + (NUM - vm)
        raw = qdis.RAW[base:base + 0x20]
        print("num @0x%x: %s" % (NUM, raw.hex(" ")))
        print("  qwords:", [hex(x) for x in struct.unpack_from("<QQQQ", raw)])
        break
