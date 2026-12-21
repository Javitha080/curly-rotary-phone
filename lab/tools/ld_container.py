"""Where do the SetupDone / SetupFinishedAllSteps / SetProhibited cfstring
objects get referenced from?

Zero adrp+add code refs -> they are reached through fixup-encoded pointer
containers (CFArray/CFSet/dict tables) or via adrp to a container.

Step 1: count adrp pages near 0x1000cf000 (sanity: does code touch it).
Step 2: scan every non-__text section for qwords whose chained decode ==
        wrapper VA -> container location.
Step 3: find adrp/add refs to each container's page+offset.
Step 4: disasm around those refs (the denylist / error table site).

Read-only.  usage: python ld_container.py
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

WRAPPERS = {
    0x1000CF190: "SetupDone",
    0x1000CF1D0: "SetupFinishedAllSteps",
    0x1000CFC90: "SetProhibited",
}

m = M.MachO(str(BIN))
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.skipdata = True

text = next(s for s in m.sections if s["name"] == "__text")
text_va, text_size = text["addr"], text["size"]
text_off = text.get("offset") or m.vm_to_off(text_va)
text_bytes = m.data[text_off:text_off + text_size]


def decode_ptr(val: int) -> int:
    return (val & 0xFFFFFFFF) | TEXT_BASE


# --- step 1: adrp page census near 0x1000cf000 -------------------------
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


pages: dict[int, int] = {}
for i in range(n - 1):
    w = words[i]
    if (w & 0x9F000000) != 0x90000000:
        continue
    pg = adrp_page(text_va + i * 4, w)
    pages[pg] = pages.get(pg, 0) + 1

print("adrp pages 0x1000ce000-0x1000d1000:")
for p in sorted(pages):
    if 0x1000CE000 <= p <= 0x1000D1000:
        print(f"   {p:#x}: {pages[p]}")

# --- step 2: containers ----------------------------------------------
print("\ncontainers holding decoded ptrs to wrappers:")
containers: dict[int, list[tuple[int, str]]] = {}
for s in m.sections:
    nm = s.get("name", "")
    if nm == "__text" or nm.startswith("__cfstring"):
        continue
    off = s.get("offset")
    if off is None:
        try:
            off = m.vm_to_off(s["addr"])
        except Exception:
            continue
    blob = m.data[off:off + s["size"]]
    for i in range(0, len(blob) - 7, 8):
        v = struct.unpack_from("<Q", blob, i)[0]
        d = decode_ptr(v)
        if d in WRAPPERS:
            va = s["addr"] + i
            containers.setdefault(va, []).append((s.get("seg", "?") + "/" + nm, WRAPPERS[d]))
            print(f"   {va:#x} [{s.get('seg','?')}/{nm}] -> {WRAPPERS[d]}  (raw={v:#x})")

# --- step 3: adrp refs to container pages ----------------------------
# collect candidate target addrs = container va (and page-aligned groups)
cont_addrs = set(containers)


def scan_refs(addrs: set[int]) -> dict[int, list[int]]:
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
            if tgt in addrs:
                hits.setdefault(pc, []).append(tgt)
        if (w2 & 0xFFC00000) == 0xF9400000:
            imm12 = (w2 >> 10) & 0xFFF
            tgt = page + (imm12 << 3)
            if tgt in addrs:
                hits.setdefault(pc, []).append(tgt)
    return hits


refs = scan_refs(cont_addrs)
print(f"\ncode refs to containers: {len(refs)}")
for pc in sorted(refs):
    sym = m.symbol_at(pc) or "?"
    print(f"\n=== ref @ {pc:#x} ({sym}) -> {[hex(a) for a in refs[pc]]}")
    off = m.vm_to_off(max(text_va, pc - 0x80))
    blob = m.data[off:off + 0x100]
    for ins in md.disasm(blob, max(text_va, pc - 0x80)):
        mark = "  <<<" if ins.address == pc else ""
        print(f"    {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}{mark}")
