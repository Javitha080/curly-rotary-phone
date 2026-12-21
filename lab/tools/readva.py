"""Read qwords/dwords at a VA in a thin Mach-O.

usage: py readva.py <macho> <hexva> [count_qwords]
"""
import struct
import sys

sys.path.insert(0, "lab/tools")
import fastdis  # noqa: E402


def main():
    path = sys.argv[1]
    va = int(sys.argv[2], 0)
    n = int(sys.argv[3]) if len(sys.argv) > 3 else 8
    d, secs = fastdis.sections(path)
    for i in range(n):
        a = va + i * 8
        s = next((x for x in secs if x.addr <= a < x.addr + x.size), None)
        if not s:
            print(f"{a:#x} <no section>")
            continue
        o = s.offset + (a - s.addr)
        if o + 8 > len(d):
            print(f"{a:#x} <eof>")
            continue
        q = struct.unpack_from("<Q", d, o)[0]
        lo = q & 0xFFFFFFFFF
        note = ""
        if (q >> 63) & 1:
            note = f" auth-rebase -> {0x100000000 + (q & 0xFFFFFFFF):#x}"
        elif (q >> 62) & 1:
            note = f" bind ordinal {q & 0xFFFF}"
        elif q >> 56 == 0 and q:
            note = f" maybe ptr -> {0x100000000 + lo:#x}"
        print(f"{a:#x}  {q:016x} {note}")


if __name__ == "__main__":
    main()
