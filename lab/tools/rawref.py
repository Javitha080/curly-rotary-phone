"""Find raw chained-fixup/pointer candidates referencing target VAs (offsets).

usage: py rawref.py <macho> <va> [va...]
Scans every 8-byte aligned qword; reports slots whose low 32 bits or low 43
bits (image-base-relative target) equal va-0x100000000, or full value equals va.
"""
import struct
import sys

sys.path.insert(0, "lab/tools")
import fastdis  # noqa: E402

d, secs = fastdis.sections(sys.argv[1])
targets = {}
for x in sys.argv[2:]:
    va = int(x, 0)
    targets[va] = va
    targets[va - 0x100000000] = va


def va_of(off):
    for s in secs:
        if s.offset <= off < s.offset + s.size:
            return s.addr + (off - s.offset)
    return None


hits = 0
for off in range(0, len(d) - 8, 8):
    q = struct.unpack_from("<Q", d, off)[0]
    if q == 0:
        continue
    cands = [q, q & 0xFFFFFFFF, q & 0x7FFFFFFFFFF, q & 0xFFFFFFFFF]
    for c in cands:
        if c in targets:
            va = va_of(off)
            print(f"{va if va else off:#x}: q={q:016x} -> {targets[c]:#x}")
            hits += 1
            break
print(f"total hits: {hits}")
