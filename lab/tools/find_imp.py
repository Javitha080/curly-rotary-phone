"""Find IMPs whose selector name equals argv[2] in a Mach-O (relative + absolute method lists)."""
import struct, sys
sys.path.insert(0, "lab/tools")
import fastdis
from rp_objcdump import Img, IMAGE_BASE

path, want = sys.argv[1], sys.argv[2]
img = Img(path)
d, secs = fastdis.sections(path)

def va_of_off(off):
    for s in secs:
        if s.offset <= off < s.offset + s.size:
            return s.addr + (off - s.offset)
    return None

def off_of_va(va):
    for s in secs:
        if s.addr <= va < s.addr + s.size:
            return s.offset + (va - s.addr)
    return None

# 1. find selector string VA
target = None
for s in secs:
    if s.name in ("__objc_methname", "__cstring"):
        chunk = d[s.offset:s.offset+s.size]
        idx = chunk.find(want.encode()+b"\x00")
        while idx >= 0:
            # must be exact null-terminated (preceded by null)
            if idx == 0 or chunk[idx-1] == 0:
                target = s.addr + idx
                break
            idx = chunk.find(want.encode()+b"\x00", idx+1)
        if target: break
print("sel string va:", hex(target) if target else None)
if not target: sys.exit(1)

# 2. find selref slots anywhere: qword decoding to target (chained fixup rebase/auth-rebase)
slots = set()
for off in range(0, len(d)-8, 8):
    q = struct.unpack_from("<Q", d, off)[0]
    cand = None
    if (q >> 63) & 1:
        cand = IMAGE_BASE + (q & 0xFFFFFFFF)
    elif not ((q >> 62) & 1):
        if (q & 0xFFFFFFFFF) < 0x4000000:
            cand = IMAGE_BASE + (q & 0xFFFFFFFFF)
    if cand == target:
        va = va_of_off(off)
        if va: slots.add(va)
print("selref slots:", [hex(x) for x in sorted(slots)])

# 3. relative method list entries: 3 int32 (name_rel, types_rel, imp_rel).
# entry at e: name_va = e + name_rel. Must land in slots.
hits = []
for off in range(0, len(d)-12, 4):
    nr, tr, ir = struct.unpack_from("<iii", d, off)
    e = va_of_off(off)
    if e is None: continue
    if (e + nr) in slots:
        imp = e + ir
        hits.append((e, imp))
print("method entries:", [(hex(e), hex(i)) for e, i in hits])
