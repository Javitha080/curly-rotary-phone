"""Proper Mach-O load-command parser: real segment/section VM map.

Replaces the naive `va = 0x100000000 + fileoff` assumption, which is only
valid when __TEXT has fileoff 0 and vmaddr 0x100000000.
"""
from __future__ import annotations

import struct
import sys

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"

MH_MAGIC_64 = 0xFEEDFACF
LC_SEGMENT_64 = 0x19
LC_SYMTAB = 0x2


def main() -> int:
    data = open(BIN, "rb").read()
    magic, cputype, cpusub, filetype, ncmds, sizeofcmds, flags, res = struct.unpack_from(
        "<IiiIIIII", data, 0
    )
    print(f"magic=0x{magic:08x} ncmds={ncmds} sizeofcmds={sizeofcmds}")
    if magic != MH_MAGIC_64:
        print("NOT a 64-bit Mach-O")
        return 1

    off = 32
    segs = []
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", data, off)
        if cmd == LC_SEGMENT_64:
            (segname,) = struct.unpack_from("<16s", data, off + 8)
            vmaddr, vmsize, fileoff, filesize, maxprot, initprot, nsects, flags = struct.unpack_from(
                "<QQQQIIII", data, off + 24
            )
            name = segname.rstrip(b"\x00").decode()
            segs.append((name, vmaddr, vmsize, fileoff, filesize, nsects))
            print(f"\nSEG {name:16s} vmaddr=0x{vmaddr:x} vmsize=0x{vmsize:x} "
                  f"fileoff=0x{fileoff:x} filesize=0x{filesize:x} nsects={nsects}")
            so = off + 72
            for _s in range(nsects):
                (sect,) = struct.unpack_from("<16s", data, so)
                (seg2,) = struct.unpack_from("<16s", data, so + 16)
                addr, size, soff, align, reloff, nreloc, sflags, r1, r2, r3 = struct.unpack_from(
                    "<QQIIIIIIII", data, so + 32
                )
                sname = sect.rstrip(b"\x00").decode()
                print(f"    sect {sname:24s} addr=0x{addr:x} size=0x{size:x} "
                      f"fileoff=0x{soff:x} flags=0x{sflags:x}")
                so += 80
        off += cmdsize

    # resolve the four strings
    print("\n=== string VA resolution ===")
    for fo, label in [
        (0x3B8B8F, "Hactivation is enabled, ... Activated."),
        (0x3B7B4C, "Could not find an activation record."),
        (0x3B62F8, "Request missing required key: %@"),
        (0x3BCCDD, "Activation record is missing the account token XML."),
        (0x3B62BB, "Failed to receive request from host: 0x%08x"),
        (0x3EE008, "HasBaseband (control)"),
    ]:
        va = None
        for name, vmaddr, vmsize, fileoff, filesize, _n in segs:
            if fileoff <= fo < fileoff + filesize:
                va = vmaddr + (fo - fileoff)
                break
        # also locate which section
        sect = None
        off = 32
        for _ in range(ncmds):
            cmd, cmdsize = struct.unpack_from("<II", data, off)
            if cmd == LC_SEGMENT_64:
                nsects = struct.unpack_from("<I", data, off + 64)[0]
                so = off + 72
                for _s in range(nsects):
                    (sname,) = struct.unpack_from("<16s", data, so)
                    addr, size, soff = struct.unpack_from("<QQI", data, so + 32)
                    if soff <= fo < soff + size:
                        sect = (sname.rstrip(b"\x00").decode(), addr, size, soff)
                    so += 80
            off += cmdsize
        print(f"  fileoff=0x{fo:x} -> va={hex(va) if va else 'UNMAPPED'}  "
              f"section={sect}  {label!r}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
