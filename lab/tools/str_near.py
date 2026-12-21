"""Dump NUL-terminated cstrings around a file offset with file offsets and nearby context."""
import sys

path = sys.argv[1]
off = int(sys.argv[2], 0)
back = int(sys.argv[3], 0) if len(sys.argv) > 3 else 0x200
fwd = int(sys.argv[4], 0) if len(sys.argv) > 4 else 0x200
d = open(path, "rb").read()
lo = max(0, off - back)
hi = min(len(d), off + fwd)
i = d.rfind(b"\x00", 0, lo) + 1
while i < hi:
    z = d.find(b"\x00", i)
    if z < 0:
        break
    b = d[i:z]
    if 2 <= len(b) <= 300 and all(32 <= c < 127 for c in b):
        mark = " <<<" if i <= off <= z else ""
        print(f"{i:#08x}  {b.decode('ascii')!r}{mark}")
    i = z + 1
