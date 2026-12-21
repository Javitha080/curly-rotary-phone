"""Data-ptr / cfstring-struct refs to 'entitlements_for_pid' (0x1000a2b5b)
and 'entitlements' (0x1000a0f77); then code refs to whatever struct/slot
holds them. Also refs to 'IgnoreUntrustedList' as a control."""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)


def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]


def dec(v):
    return (v & 0xFFFFFFFF) | TEXT


def read_cstr(va, limit=200):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""


def sym(va):
    try:
        s = m.symbol_at(va)
        if isinstance(s, tuple):
            return s[0]
        if isinstance(s, str) and s and s != "None":
            return s
    except Exception:
        pass
    return None


def fn_start(a, span=0x4000):
    p = a
    while p > a - span:
        try:
            if struct.unpack_from("<I", data, m.vm_to_off(p))[0] == 0xD503237F:
                return p
        except Exception:
            return None
        p -= 4
    return None


NEEDLES = {
    0x1000A2B5B: "entitlements_for_pid",
    0x1000A0F77: "entitlements",
    0x1000A0FAF: "entitlements are now being tested",
}

# 1. raw pointer qwords in data pointing at the cstrings
print("=== raw qword ptrs -> cstrings ===")
structs = []
for v in range(0x1000A0000, 0x1000E0000, 8):
    try:
        q = qword(v)
    except Exception:
        continue
    for tgt, name in NEEDLES.items():
        if q == tgt:
            print(f"  [{v:#x}] = {tgt:#x} {name!r}")
            structs.append(v)

# 2. cfstring structs (ptr field at +16)
print("\n=== cfstring structs -> cstrings ===")
for v in range(0x1000A0000, 0x1000E0000, 8):
    try:
        ptr = dec(qword(v + 16))
        ln = qword(v + 24)
    except Exception:
        continue
    for tgt, name in NEEDLES.items():
        if ptr == tgt and 0 < ln < 400:
            print(f"  struct {v:#x} -> {name!r} (len {ln})")
            structs.append(v)

# 3. code refs to each discovered struct/slot (adrp+add exact)
print("\n=== code refs (adrp+add) to discovered locs ===")
locs = set(structs)
if locs:
    for off in range(4, min(0xC0000, len(data) - 7), 4):
        w = struct.unpack_from("<I", data, off)[0]
        if (w & 0xFFC00000) != 0x91000000:
            continue
        imm12 = (w >> 10) & 0xFFF
        w2 = struct.unpack_from("<I", data, off - 4)[0]
        if (w2 & 0x9F000000) != 0x90000000:
            continue
        immlo = (w2 >> 29) & 3
        immhi = (w2 >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= 1 << 21
        page = ((TEXT + off - 4) & ~0xFFF) + (imm << 12)
        tgt = page + imm12
        if tgt in locs:
            pc = TEXT + off
            st = fn_start(pc)
            st_s = f"{st:#x}" if st else "?"
            print(f"  {pc:#x} -> {tgt:#x} fn={st_s} {sym(st) if st else ''}")
