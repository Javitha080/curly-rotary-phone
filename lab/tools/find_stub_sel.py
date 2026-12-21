"""Find the __objc_stubs stub that loads a given selector string.

usage: py find_stub_sel.py <macho> <selname-string-va>
Scans __objc_methname for the string (must equal exact C string at VA),
finds selref slot via raw pointer scan, then finds the stub in __objc_stubs.
"""
import struct
import sys

sys.path.insert(0, "lab/tools")
from macho_tool import MachO

m = MachO(sys.argv[1])
sel_va = int(sys.argv[2], 0)

# find selref slot(s): 8-byte aligned qwords whose decoded chained pointer == sel_va
slots = []
for off in range(0, len(m.data) - 8, 8):
    q = struct.unpack_from("<Q", m.data, off)[0]
    cand = None
    if (q >> 63) & 1:
        cand = 0x100000000 + (q & 0xFFFFFFFF)
    elif (q & 0xFFFF000000000000) == 0:
        cand = None
    if cand == sel_va:
        s = m.section_of(m.vm_to_off if False else 0)
    # fallback below
for sec in m.sections:
    if sec["name"] != "__DATA":
        continue
# simpler: use fastdis sections
import fastdis  # noqa: E402
d, secs = fastdis.sections(sys.argv[1])


def va_of_off(off):
    for s in secs:
        if s.offset <= off < s.offset + s.size:
            return s.addr + (off - s.offset)
    return None


slots = []
for off in range(0, len(d) - 8, 8):
    q = struct.unpack_from("<Q", d, off)[0]
    if (q >> 63) & 1:
        cand = 0x100000000 + (q & 0xFFFFFFFF)
    elif (q >> 62) & 1:
        cand = None
    else:
        cand = 0x100000000 + (q & 0xFFFFFFFFF) if (q & 0xFFFFFFFFF) < 0x4000000 else None
    if cand == sel_va:
        va = va_of_off(off)
        if va:
            slots.append(va)
print("sel slots:", [hex(x) for x in slots])

for sec in m.sections:
    if sec["name"] != "__objc_stubs":
        continue
    a = sec["addr"]
    end = a + sec["size"]
    while a < end:
        code = m.read(a, 16)
        if not code or len(code) < 8:
            break
        ins0 = struct.unpack_from("<I", code, 0)[0]
        ins1 = struct.unpack_from("<I", code, 4)[0]
        # adrp x1, page ; ldr x1, [x1, #imm]
        if (ins0 & 0x9F00001F) == 0x90000001 and (ins1 & 0xFFC003FF) == 0xF9400021:
            immlo = (ins0 >> 29) & 3
            immhi = (ins0 >> 5) & 0x7FFFF
            imm = (immhi << 2) | immlo
            if imm & (1 << 20):
                imm -= 1 << 21
            page = (a & ~0xFFF) + (imm << 12)
            disp = ((ins1 >> 10) & 0xFFF) << 3
            tgt = page + disp
            if tgt in slots:
                print(f"stub {a:#x} loads selref {tgt:#x} for sel {sel_va:#x}")
        a += 16
