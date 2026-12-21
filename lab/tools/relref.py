"""Scan a Mach-O for 4-byte signed relative references (rel from own VA) to a target VA.

usage: py relref.py <macho> <target_va> [scan_section_name]
Prints ref position VA, value, and containing section.
"""
import struct
import sys

sys.path.insert(0, "lab/tools")
import fastdis  # noqa: E402


def main():
    path = sys.argv[1]
    target = int(sys.argv[2], 0)
    only = sys.argv[3] if len(sys.argv) > 3 else None
    d, secs = fastdis.sections(path)
    for s in secs:
        nm = getattr(s, "sectname", "") or ""
        if only and only != nm:
            continue
        if not s.size or s.size > 80_000_000:
            continue
        off = s.offset
        blob = d[off:off + s.size]
        for i in range(0, len(blob) - 3):
            v = struct.unpack_from("<i", blob, i)[0]
            pos = s.addr + i
            if pos + v == target:
                print(f"ref@{pos:#x} -> {target:#x} (val={v}) in {getattr(s,'segname','')},{nm}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
