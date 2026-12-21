"""Scan executable sections for immediate constants of interest.

usage: py scan_imm.py <macho> <hex> [hex...]
"""
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

LC_SEGMENT_64 = 0x19


def sections(path):
    d = open(path, "rb").read()
    ncmds = struct.unpack_from("<I", d, 16)[0]
    off = 32
    out = []
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", d, off)
        if cmd == LC_SEGMENT_64:
            seg = d[off + 8:off + 24].split(b"\0")[0].decode()
            nsects = struct.unpack_from("<I", d, off + 64)[0]
            soff = off + 72
            for _s in range(nsects):
                sname = d[soff:soff + 16].split(b"\0")[0].decode()
                segname = d[soff + 16:soff + 32].split(b"\0")[0].decode()
                addr, size = struct.unpack_from("<QQ", d, soff + 32)
                foff = struct.unpack_from("<I", d, soff + 48)[0]
                out.append((segname or seg, sname, addr, size, foff))
                soff += 80
        off += cmdsize
    return d, out


def main(argv):
    path = argv[1]
    want = {int(x, 0) for x in argv[2:]}
    d, secs = sections(path)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.skipdata = True
    for seg, name, addr, size, foff in secs:
        if name not in ("__text", "__text_exec", "__stubs", "__auth_stubs"):
            continue
        code = d[foff:foff + size]
        for insn in md.disasm(code, addr):
            if insn.id == 0:
                continue
            if insn.mnemonic not in ("mov", "movz", "movn", "orr", "add"):
                continue
            ops = insn.op_str
            for w in want:
                if f"#0x{w:x}" in ops or f"#{w}" in ops or f"#0x{w:x} " in ops:
                    print(f"{insn.address:#x} {insn.mnemonic} {ops}")


if __name__ == "__main__":
    main(sys.argv)
