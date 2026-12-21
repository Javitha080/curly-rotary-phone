"""Fast range disassembler: header + LC_SEGMENT_64 only, no symtab/fixups.

usage: py fastdis.py <macho> <hexva> [count] [--raw]
"""
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

LC_SEGMENT_64 = 0x19


class Sec:
    __slots__ = ("seg", "name", "addr", "size", "offset")

    def __init__(self, seg, name, addr, size, offset):
        self.seg, self.name, self.addr, self.size, self.offset = seg, name, addr, size, offset


def sections(path):
    d = open(path, "rb").read()
    if struct.unpack_from("<I", d, 0)[0] != 0xFEEDFACF:
        raise SystemExit("not thin arm64 macho")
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
                out.append(Sec(segname or seg, sname, addr, size, foff))
                soff += 80
        off += cmdsize
    return d, out


def main():
    path = sys.argv[1]
    start = int(sys.argv[2], 16)
    count = int(sys.argv[3]) if len(sys.argv) > 3 else 400
    raw = "--raw" in sys.argv
    d, secs = sections(path)
    sec = next((s for s in secs if s.addr <= start < s.addr + s.size), None)
    if sec is None:
        print(f"; no section contains {start:#x}")
        return 1
    off = sec.offset + (start - sec.addr)
    nbytes = min(count * 4, sec.addr + sec.size - start)
    code = d[off:off + nbytes]
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = False
    md.skipdata = bool(raw)
    print(f"; {sec.seg},{sec.name} start={start:#x} fileoff={off:#x} bytes={len(code)}")
    n = 0
    for insn in md.disasm(code, start):
        print(f"{insn.address:#012x}  {insn.bytes.hex():<10} {insn.mnemonic:<8} {insn.op_str}")
        n += 1
        if n >= count:
            break
        if insn.mnemonic in ("ret", "retab") and not raw:
            break
    return 0


if __name__ == "__main__":
    sys.exit(main())
