"""Raw BL scanner: find every `bl <target>` in __TEXT of the target binary."""
from __future__ import annotations

import struct
import sys
from pathlib import Path

MAD = Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")


def segments(b: bytes):
    ncmds = struct.unpack_from("<I", b, 16)[0]
    off = 32
    segs = []
    for _ in range(ncmds):
        c, s = struct.unpack_from("<II", b, off)
        if c == 0x19:
            name = b[off + 8:off + 24].rstrip(b"\x00").decode()
            va, vs, fo, fs = struct.unpack_from("<QQQQ", b, off + 24)
            segs.append((name, va, vs, fo, fs))
        off += s
    return segs


def main() -> int:
    b = MAD.read_bytes()
    segs = segments(b)
    tva, tfo, tfs = [(v, fo, fs) for n, v, vs, fo, fs in segs if n == "__TEXT"][0]
    args = [a for a in sys.argv[1:] if not a.startswith("-")]
    if not args:
        print("usage: bl_targets.py <hex target> [hex target ...]")
        return 1
    for arg in args:
        target = int(arg, 16)
        hits = []
        for i in range(0, tfs - 4, 4):
            w = struct.unpack_from("<I", b, tfo + i)[0]
            if (w >> 26) == 0x25:
                imm26 = w & 0x3FFFFFF
                if imm26 & (1 << 25):
                    imm26 -= 1 << 26
                if tva + i + imm26 * 4 == target:
                    hits.append(tva + i)
        print(f"{arg}: {len(hits)}")
        for h in hits:
            print("   ", hex(h))
    return 0


if __name__ == "__main__":
    sys.exit(main())
