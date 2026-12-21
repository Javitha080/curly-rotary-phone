"""Byte-level diff between two thin arm64 Mach-O builds.

Prints differing runs mapped to virtual addresses, optionally disassembling
each run's neighbourhood in both binaries. Read-only.

usage:
  py bin_diff.py <old> <new> [--min N] [--max-runs K] [--dis N]
"""
from __future__ import annotations

import sys

sys.path.insert(0, "lab/tools")
from macho_tool import MachO, disasm, fmt  # noqa: E402


def seg_of(m: MachO, off: int):
    for s in m.segments:
        if s["fileoff"] <= off < s["fileoff"] + s["filesize"]:
            delta = off - s["fileoff"]
            return s, s["vmaddr"] + delta
    return None, None


def runs(a: bytes, b: bytes):
    out = []
    start = None
    for i in range(min(len(a), len(b))):
        if a[i] != b[i]:
            if start is None:
                start = i
        else:
            if start is not None:
                out.append((start, i))
                start = None
    if start is not None:
        out.append((start, min(len(a), len(b))))
    return out


def main(argv) -> int:
    old, new = argv[1], argv[2]
    min_run = 4
    max_runs = 60
    dis_n = 0
    i = 3
    while i < len(argv):
        if argv[i] == "--min":
            min_run = int(argv[i + 1]); i += 2
        elif argv[i] == "--max-runs":
            max_runs = int(argv[i + 1]); i += 2
        elif argv[i] == "--dis":
            dis_n = int(argv[i + 1]); i += 2
        else:
            i += 1

    ma, mb = MachO(old), MachO(new)
    print(f"old {old}: {len(ma.data)} bytes")
    print(f"new {new}: {len(mb.data)} bytes")
    if len(ma.data) != len(mb.data):
        print("size differs; runs capped to common length")

    all_runs = [r for r in runs(ma.data, mb.data) if r[1] - r[0] >= min_run]
    print(f"diff runs >= {min_run} bytes: {len(all_runs)} (showing {min(max_runs, len(all_runs))})")
    for s, e in all_runs[:max_runs]:
        seg, va = seg_of(ma, s)
        name = seg["name"] if seg else "?"
        raw_a = ma.data[s:e][:32].hex()
        raw_b = mb.data[s:e][:32].hex()
        print(f"\n[{s:#x}-{e:#x}] len {e - s:#x} va {va if va is None else hex(va)} {name}")
        print(f"  old {raw_a}")
        print(f"  new {raw_b}")
        if dis_n and va is not None:
            start = max(seg["vmaddr"], va - 0x20)
            print("  --- old ---")
            print(fmt(ma, disasm(ma, start, dis_n)))
            print("  --- new ---")
            print(fmt(mb, disasm(mb, start, dis_n)))
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
