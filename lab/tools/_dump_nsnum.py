"""Dump the NSConstantIntegerNumber objects used by DeviceType::init (0x1003f9d30..0x1003f9dd0)."""
import struct

import fixups
import qdis

for va in (0x1003f9d18, 0x1003f9d30, 0x1003f9d48, 0x1003f9d60, 0x1003f9d78,
           0x1003f9d90, 0x1003f9da8, 0x1003f9dc0):
    slot = fixups.slot(va)
    for name, vm, vs, fo, fs in qdis.SEG:
        if vm <= va < vm + fs:
            off = fo + (va - vm)
            raw = qdis.RAW[off:off + 32]
            print("0x%x slot=%s" % (va, slot))
            print("   " + raw.hex(" "))
            try:
                print("   qwords:", [hex(x) for x in struct.unpack_from("<QQQQ", raw)])
                print("   signed:", [struct.unpack_from("<q", raw, i)[0] for i in (0, 8, 16, 24)])
            except struct.error:
                pass
            break
