"""Enumerate every _data_ark_set call site with annotated context.

For each call: enclosing symbol, and the cfstrings/selectors materialised in the
preceding window (these are the key + value arguments).
"""
from __future__ import annotations

import struct
import sys

sys.path.insert(0, "lab/tools")
import ma_annot as A  # noqa: E402

TARGET = 0x1002E1788  # _data_ark_set


def bl_to(target: int) -> list[int]:
    hits = []
    fo = 0
    n = len(A.RAW)
    while fo + 4 <= n:
        w = struct.unpack_from("<I", A.RAW, fo)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x3FFFFFF
            if imm & 0x2000000:
                imm -= 0x4000000
            va = A.off2va(fo)
            if va is not None and va + imm * 4 == target:
                hits.append(va)
        fo += 4
    return hits


def annotate_window(site: int, back: int = 0x90, fwd: int = 0x10) -> list[str]:
    return A.annotate(site - back, site + fwd)


def main() -> int:
    hits = bl_to(TARGET)
    print(f"_data_ark_set call sites: {len(hits)}\n")
    for h in hits:
        sym = A.nearest(h)
        print("=" * 100)
        print(f"{h:#x}  in {sym[1] or '?'} +{h - sym[0]:#x}  ({sym[0]:#x})")
        for line in annotate_window(h):
            print((">> " if line.startswith(f"{h:#010x}:") else "   ") + line)
        print()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
