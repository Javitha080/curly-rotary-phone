#!/usr/bin/env python3
"""List Mach-O segments/sections and optionally dump strings in a file range."""
import re
import struct
import sys


def main(path, dump_off=None, dump_len=None):
    d = open(path, "rb").read()
    magic, cpu, sub, ftype, ncmds, sizeofcmds, flags, res = struct.unpack_from("<IiiIIIII", d, 0)
    print("magic=%#x ftype=%d ncmds=%d" % (magic, ftype, ncmds))
    off = 32
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", d, off)
        if cmd == 0x19:
            seg = d[off + 8:off + 24].split(b"\0")[0].decode("latin1")
            nsects = struct.unpack_from("<I", d, off + 64)[0]
            soff = off + 72
            for i in range(nsects):
                sect = d[soff:soff + 16].split(b"\0")[0].decode("latin1")
                sseg = d[soff + 16:soff + 32].split(b"\0")[0].decode("latin1")
                addr, size, offset = struct.unpack_from("<QQI", d, soff + 32)
                print("  SECT %-16s %-16s addr=%#x size=%#x off=%#x" % (seg, sect, addr, size, offset))
                soff += 80
        off += cmdsize
    if dump_off is not None:
        blob = d[int(dump_off, 0):int(dump_off, 0) + int(dump_len, 0)]
        for m in re.finditer(b"[ -~]{4,}", blob):
            s = m.group().decode("latin1")
            if "pmap" in s.lower() or "cs_" in s or "jit" in s.lower():
                print("STR %#x %s" % (int(dump_off, 0) + m.start(), s[:200]))


if __name__ == "__main__":
    a = sys.argv[1:]
    main(a[0], a[1] if len(a) > 1 else None, a[2] if len(a) > 2 else None)
