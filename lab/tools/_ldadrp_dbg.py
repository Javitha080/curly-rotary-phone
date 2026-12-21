"""Debug: which adrp pages does lockdownd's __text actually materialize,
and is there any adrp targeting the buddy-cluster / fmt-string pages?

If pages 0x10009f000 / 0x1000a4000 have zero adrp, the refs use another
shape (literal pool, pointer arrays with chained fixups, objc message
paths) and the denylist lives elsewhere.
"""
from __future__ import annotations

import pathlib
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\lockdownd"
)

m = M.MachO(str(BIN))
text = next(s for s in m.sections if s["name"] == "__text")
off, va, size = text["offset"], text["addr"], text["size"]
blob = m.data[off:off + size]
n = len(blob) // 4
words = struct.unpack_from("<%dI" % n, blob, 0)


def se(v, b):
    s = 1 << (b - 1)
    return (v & (s - 1)) - (v & s)


def adrp_page(pc, w):
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = se((immhi << 2) | immlo, 21)
    return (pc & ~0xFFF) + (imm << 12)


pages: dict[int, int] = {}
for i in range(n - 1):
    w = words[i]
    if (w & 0x9F000000) != 0x90000000:
        continue
    pc = va + i * 4
    pg = adrp_page(pc, w)
    pages[pg] = pages.get(pg, 0) + 1

want = [0x10009F000, 0x1000A4000, 0x10009E000, 0x1000A5000]
print("adrp counts for target pages:")
for p in want:
    print(f"   {p:#x}: {pages.get(p, 0)}")

print("\nany adrp page inside cstring range 0x100097000-0x1000b2000:")
cs = {p: c for p, c in pages.items() if 0x100097000 <= p < 0x1000B2000}
for p in sorted(cs):
    print(f"   {p:#x}: {cs[p]}")

# show the neighborhood of every adrp to page 0x1000a4000 / 0x10009f000
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.skipdata = True
for i in range(n - 1):
    w = words[i]
    if (w & 0x9F000000) != 0x90000000:
        continue
    pc = va + i * 4
    pg = adrp_page(pc, w)
    if pg in (0x10009F000, 0x1000A4000):
        print(f"\nadrp @ {pc:#x} -> page {pg:#x} (sym={m.symbol_at(pc)})")
        for ins in md.disasm(blob[i * 4:i * 4 + 32], pc):
            print(f"    {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}")
