"""Raw string scan of a Mach-O with file offset -> VA mapping; filter substrings."""
import pathlib
import struct
import sys

path = sys.argv[1]
needles = [s.lower() for s in sys.argv[2:]]

raw = pathlib.Path(path).read_bytes()
magic = struct.unpack_from("<I", raw, 0)[0]
if magic != 0xFEEDFACF:
    raise SystemExit("not a thin 64-bit Mach-O")
ncmds = struct.unpack_from("<I", raw, 16)[0]
off = 32
segs = []
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from("<II", raw, off)
    if cmd == 0x19:
        name = raw[off + 8:off + 24].split(b"\0")[0].decode("ascii", "replace")
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", raw, off + 24)
        segs.append((name, vmaddr, vmsize, fileoff, filesize))
    if cmdsize <= 0:
        break
    off += cmdsize


def off2va(o):
    for name, vmaddr, vmsize, fileoff, filesize in segs:
        if fileoff <= o < fileoff + filesize:
            return vmaddr + (o - fileoff)
    return None


i = 0
while True:
    i = raw.find(b"\0", i)
    if i < 0:
        break
    j = raw.find(b"\0", i + 1)
    if j < 0:
        break
    s = raw[i + 1:j]
    if 4 <= len(s) <= 120:
        try:
            txt = s.decode("utf-8")
        except UnicodeDecodeError:
            txt = None
        if txt and all(32 <= ord(c) < 127 for c in txt):
            low = txt.lower()
            if any(n in low for n in needles):
                va = off2va(i + 1)
                print(f"{va:#x} {txt}" if va else f"<no-va> {txt}")
    i = j
