"""(1) STP/STUR stores at +0x48/+0x50 (pair stores missed earlier);
(2) code xrefs to 'entitlements_for_pid' 0x1000a2b5b and 'entitlements'
    0x1000a0f77 (adrp+add raw scan, exact target)."""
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


# ---- 1. pair stores ----
print("=== STP/STUR stores at +0x48 / +0x50 ===")
for off in range(0, min(0xC0000, len(data) - 4), 4):
    w = struct.unpack_from("<I", data, off)[0]
    hit = None
    # STP 64-bit signed-offset / pre / post index
    if (w & 0xFFC00000) in (0xA9000000, 0xA9800000, 0xA8800000):
        imm7 = (w >> 15) & 0x7F
        if imm7 >= 64:
            imm7 -= 128
        off64 = imm7 * 8
        if off64 in (0x48, 0x50):
            hit = ("stp x", off64, (w >> 10) & 0x1F, (w >> 5) & 0x1F, w & 0x1F)
    # STP 32-bit
    elif (w & 0xFFC00000) in (0x29000000, 0x29800000, 0x28800000):
        imm7 = (w >> 15) & 0x7F
        if imm7 >= 64:
            imm7 -= 128
        off32 = imm7 * 4
        if off32 in (0x48, 0x50):
            hit = ("stp w", off32, (w >> 10) & 0x1F, (w >> 5) & 0x1F, w & 0x1F)
    # STUR 64/32 unscaled
    elif (w & 0xFFC00000) == 0xF8000000:
        imm9 = (w >> 12) & 0x1FF
        if imm9 >= 256:
            imm9 -= 512
        if imm9 in (0x48, 0x50):
            hit = ("stur x", imm9, 0, (w >> 5) & 0x1F, w & 0x1F)
    elif (w & 0xFFC00000) == 0xB8000000:
        imm9 = (w >> 12) & 0x1FF
        if imm9 >= 256:
            imm9 -= 512
        if imm9 in (0x48, 0x50):
            hit = ("stur w", imm9, 0, (w >> 5) & 0x1F, w & 0x1F)
    if hit:
        pc = TEXT + off
        st = fn_start(pc, 0x2000)
        st_s = f"{st:#x}" if st else "?"
        print(f"  {pc:#x} {hit[0]} @+{hit[1]:#x} rt={hit[4]} rn={hit[3]} fn={st_s} {sym(st) if st else ''}")

# ---- 2. xrefs to strings (adrp+add raw) ----
targets = {0x1000A2B5B: "entitlements_for_pid", 0x1000A0F77: "entitlements",
           0x1000A0FAF: "entitlements are now being tested",
           0x1000A2B5B: "entitlements_for_pid"}
print("\n=== adrp+add xrefs ===")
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
    if tgt in targets:
        pc = TEXT + off
        st = fn_start(pc)
        st_s = f"{st:#x}" if st else "?"
        print(f"  {pc:#x} -> {tgt:#x} '{targets[tgt]}' fn={st_s} {sym(st) if st else ''}")
