"""Reconstruct the __DATA_CONST.__const tables around 0x1000bda00 /
0x1000bdc80 that hold the SetupDone / SetupFinishedAllSteps / SetProhibited
cfstring pointers, then find adrp+add code refs to them (page 0x1000bd000).

Read-only.  usage: python ld_denytable.py
"""
from __future__ import annotations

import pathlib
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\lockdownd"
)
TEXT_BASE = 0x100000000

m = M.MachO(str(BIN))
data = m.data
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.skipdata = True

cstr_sec = next(s for s in m.sections if s["name"] == "__cstring")
cstr_va, cstr_off = cstr_sec["addr"], cstr_sec.get("offset") or m.vm_to_off(cstr_sec["addr"])


def read_cstr(va: int) -> str:
    if not (cstr_va <= va < cstr_va + cstr_sec["size"]):
        return f"<{va:#x}>"
    i = va - cstr_va
    end = data.index(b"\x00", cstr_off + i)
    return data[cstr_off + i:end].decode("utf-8", "replace")


def dec(v: int) -> int:
    return (v & 0xFFFFFFFF) | TEXT_BASE


def describe(va: int) -> str:
    """decode a qword at va: cfstring struct? cstring ptr? raw?"""
    try:
        off = m.vm_to_off(va)
    except Exception:
        return f"{va:#x}: <unmapped>"
    v = struct.unpack_from("<Q", data, off)[0]
    d = dec(v)
    # cfstring struct? check isa shape
    isa, flags, ptr, ln = struct.unpack_from("<QQQQ", data, off)
    if (isa >> 32) in (0xC0156AE1, 0) and flags in (0x7C8, 0x7C0, 0x7CC):
        cstr = dec(ptr)
        return f"{va:#x}: CFSTR len={ln} {read_cstr(cstr)!r}"
    # plain ptr?
    if cstr_va <= d < cstr_va + cstr_sec["size"]:
        return f"{va:#x}: ptr->cstr {read_cstr(d)!r}"
    if 0x100000000 <= d < 0x100100000:
        inner = describe_inner(d)
        return f"{va:#x}: ptr->{inner}"
    return f"{va:#x}: {v:#x}"


def describe_inner(d: int) -> str:
    try:
        off = m.vm_to_off(d)
        isa, flags, ptr, ln = struct.unpack_from("<QQQQ", data, off)
        if flags in (0x7C8, 0x7C0, 0x7CC) and ln < 300:
            return f"CFSTR({read_cstr(dec(ptr))!r})"
    except Exception:
        pass
    return f"{d:#x}"


text = next(s for s in m.sections if s["name"] == "__text")
text_va = text["addr"]
text_off = text.get("offset") or m.vm_to_off(text_va)
text_bytes = data[text_off:text_off + text["size"]]
n = len(text_bytes) // 4
words = struct.unpack_from("<%dI" % n, text_bytes, 0)


def se(v, b):
    s = 1 << (b - 1)
    return (v & (s - 1)) - (v & s)


def adrp_page(pc, w):
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = se((immhi << 2) | immlo, 21)
    return (pc & ~0xFFF) + (imm << 12)


# --- dump the tables ---------------------------------------------------
for center, span, label in ((0x1000BDA00, 0x60, "table A (SetupDone area)"),
                            (0x1000BDCB0, 0x80, "table B (SetProhibited area)")):
    print(f"\n=== {label} ===")
    for va in range(center, center + span, 8):
        print("   " + describe(va))

# --- code refs ---------------------------------------------------------
targets = {0x1000BDA18, 0x1000BDA28, 0x1000BDCE0}
# also any addr in the tables' neighborhood that adrp+add could hit
hits: dict[int, list[int]] = {}
for i in range(n - 1):
    w = words[i]
    if (w & 0x9F000000) != 0x90000000:
        continue
    pc = text_va + i * 4
    page = adrp_page(pc, w)
    w2 = words[i + 1]
    if (w2 & 0xFFC00000) == 0x91000000:
        imm12 = (w2 >> 10) & 0xFFF
        sh = (w2 >> 22) & 1
        tgt = page + (imm12 << (12 if sh else 0))
        if tgt in targets:
            hits.setdefault(pc, []).append(tgt)
    if (w2 & 0xFFC00000) == 0xF9400000:
        imm12 = (w2 >> 10) & 0xFFF
        tgt = page + (imm12 << 3)
        if tgt in targets:
            hits.setdefault(pc, []).append(tgt)

print(f"\ncode refs to table slots: {len(hits)}")
for pc in sorted(hits):
    sym = m.symbol_at(pc) or "?"
    print(f"\n=== ref @ {pc:#x} ({sym}) -> {[hex(a) for a in hits[pc]]}")
    off = m.vm_to_off(max(text_va, pc - 0x40))
    blob = data[off:off + 0xC0]
    for ins in md.disasm(blob, max(text_va, pc - 0x40)):
        mark = "  <<<" if ins.address == pc else ""
        print(f"    {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}{mark}")
