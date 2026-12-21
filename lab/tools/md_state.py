"""mobileactivationd: locate FactoryActivated/Unactivated state strings and
their code refs; also list lockdownd's dylib loads (where does
MAEGetActivationStateWithError come from)."""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BASE = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2")
MD = BASE / "usr/libexec/mobileactivationd"
LD = BASE / "usr/libexec/lockdownd"
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

# --- lockdownd dylib loads (raw load-command walk) ---
print("=== lockdownd dylibs ===")
d = LD.read_bytes()
magic = struct.unpack_from("<I", d, 0)[0]
assert magic in (0xFEEDFACF, 0xCFFAEDFE), hex(magic)
ncmds = struct.unpack_from("<I", d, 16)[0]
off = 32
for _ in range(ncmds):
    cmd, size = struct.unpack_from("<II", d, off)
    if cmd in (0xC, 0x18, 0x20, 0x8000001C, 0x80000022):  # LOAD_DYLIB variants
        name_off = struct.unpack_from("<I", d, off + 8)[0]
        end = d.index(b"\x00", off + name_off)
        print("  ", d[off + name_off:end].decode())
    off += size

# --- mobileactivationd strings ---
print("\n=== mobileactivationd string hits ===")
mdd = MD.read_bytes()
for s in (b"FactoryActivated", b"kMAActivationState", b"Unactivated", b"GetActivationState"):
    idxs = []
    i = mdd.find(s)
    while i != -1 and len(idxs) < 8:
        idxs.append(i)
        i = mdd.find(s, i + 1)
    print(f"  {s!r}: {[hex(x) for x in idxs]}")

# --- xrefs: need vm mapping for mobileactivationd ---
m = M.MachO(str(MD))
print("\n=== mobileactivationd segments ===")
for s in m.segments if isinstance(m.segments, list) else []:
    print("  ", s)

def qword(va):
    return struct.unpack_from("<Q", m.data, m.vm_to_off(va))[0]

def dec(v): return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=120):
    try:
        off = m.vm_to_off(va)
        end = m.data.index(b"\x00", off)
        return m.data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def cfstr(cva):
    try:
        sva = dec(qword(cva))
        _a, _b, ptr, _c = struct.unpack_from("<QQQQ", m.data, m.vm_to_off(sva))
        return read_cstr(dec(ptr))
    except Exception:
        return ""

# find vm addrs of the FactoryActivated cstring(s)
hits = []
i = mdd.find(b"FactoryActivated\x00")
while i != -1:
    hits.append(i)
    i = mdd.find(b"FactoryActivated\x00", i + 1)
print("\nFactoryActivated fileoffs:", [hex(x) for x in hits])

# map fileoff -> vm via segments (fileoff 0 base assumption fails; use m.vm_to_off inverse)
# build inverse map from vm_to_off by scanning segments
segs = m.segments
inv = []
for s in segs:
    if not isinstance(s, dict): continue
    fo, va, sz = s.get("fileoff"), s.get("vmaddr"), s.get("vmsize") or s.get("size")
    if fo is not None and va is not None:
        inv.append((fo, va, s.get("filesize") or sz))

def off_to_vm(o):
    for fo, va, sz in inv:
        if fo <= o < fo + sz:
            return va + (o - fo)
    return None

for o in hits:
    print(f"  fileoff {o:#x} -> vm {off_to_vm(o):#x}" if off_to_vm(o) else f"  {o:#x} unmapped")

# scan code for adrp+add targeting those vm addrs
def adrp_page(w, pc):
    if (w & 0x9F000000) != 0x90000000: return None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20): imm -= (1 << 21)
    return (pc & ~0xFFF) + (imm << 12)

targets = [off_to_vm(o) for o in hits if off_to_vm(o)]
refs = []
# scan __TEXT of mobileactivationd
text_sz = 0x400000
for off in range(0, min(text_sz, len(m.data) - 7), 4):
    w = struct.unpack_from("<I", m.data, off)[0]
    if (w & 0xFFC00000) == 0x91000000:
        imm12 = (w >> 10) & 0xFFF
        w2 = struct.unpack_from("<I", m.data, off - 4)[0]
        pg = adrp_page(w2, TEXT + off - 4)
        if pg is None: continue
        for t in targets:
            if pg + imm12 == t:
                refs.append((TEXT + off, t))
print("\nadrp+add refs to FactoryActivated:")
for pc, t in refs[:30]:
    print(f"  {pc:#x} -> {t:#x}")
