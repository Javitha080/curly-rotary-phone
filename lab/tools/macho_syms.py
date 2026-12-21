"""List symbols from LC_SYMTAB of a Mach-O (if present).

usage: py macho_syms.py <macho> [substring ...]
"""
from __future__ import annotations

import struct
import sys


def main(argv):
    path = argv[1]
    needles = [a for a in argv[2:]]
    d = open(path, "rb").read()
    magic = struct.unpack_from("<I", d, 0)[0]
    if magic != 0xFEEDFACF:
        print(f"unexpected magic {magic:#x}")
        return 1
    ncmds = struct.unpack_from("<I", d, 16)[0]
    off = 32
    found = False
    for _ in range(ncmds):
        cmd, sz = struct.unpack_from("<II", d, off)
        if cmd == 2:  # LC_SYMTAB
            symoff, nsyms, stroff, strsize = struct.unpack_from("<IIII", d, off + 8)
            print(f"symtab nsyms={nsyms} symoff={symoff:#x} strsize={strsize}")
            found = True
            shown = 0
            for i in range(nsyms):
                n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from("<IBBHQ", d, symoff + i * 16)
                if not n_strx:
                    continue
                e = d.find(b"\x00", stroff + n_strx)
                nm = d[stroff + n_strx:e].decode("utf-8", "replace")
                if not needles or any(n in nm for n in needles):
                    print(f"  {n_value:#018x} {n_type:#04x} {nm}")
                    shown += 1
                    if shown >= 400:
                        print("  ...")
                        break
        off += sz
    if not found:
        print("no LC_SYMTAB")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
