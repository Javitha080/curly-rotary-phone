"""Two-pronged search for the SetupDone denylist reference:

A. whole-file qwords decoding to the CSTRING VAs (char* struct fields in
   tables) -> container -> code refs to container
B. wide disasm of every adrp landing on the cstring page 0x1000a4000
   (9 sites; add may not be the immediately-next instruction)

Read-only.  usage: python ld_cstr_refs.py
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

CSTRS = {
    0x1000A4B6D: "SetupDone",
    0x1000A4B9F: "SetupFinishedAllSteps",
    0x1000A524C: "SetProhibited",
    0x10009FED4: "attempting-to-set-fmt",
}

m = M.MachO(str(BIN))
data = m.data
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.skipdata = True

text = next(s for s in m.sections if s["name"] == "__text")
text_va = text["addr"]
text_off = text.get("offset") or m.vm_to_off(text_va)
text_bytes = m.data[text_off:text_off + text["size"]]
n = len(text_bytes) // 4
words = struct.unpack_from("<%dI" % n, text_bytes, 0)


def decode_ptr(v: int) -> int:
    return (v & 0xFFFFFFFF) | TEXT_BASE


def section_of(off: int) -> str:
    for s in m.sections:
        so = s.get("offset")
        if so is None:
            try:
                so = m.vm_to_off(s["addr"])
            except Exception:
                continue
        if so <= off < so + s["size"]:
            return f"{s.get('seg','?')}/{s.get('name','?')}"
    return "?"


print("=== A. whole-file pointers to cstrings ===")
containers: dict[int, str] = {}
for off in range(0, len(data) - 7, 8):
    v = struct.unpack_from("<Q", data, off)[0]
    d = decode_ptr(v)
    if d in CSTRS:
        print(f"   fileoff {off:#x} [{section_of(off)}] -> {CSTRS[d]} raw={v:#x}")
        try:
            va = None
            for s in m.sections:
                so = s.get("offset")
                if so is None:
                    continue
                if so <= off < so + s["size"]:
                    va = s["addr"] + (off - so)
                    break
            if va:
                containers[va] = CSTRS[d]
        except Exception:
            pass


def se(v, b):
    s = 1 << (b - 1)
    return (v & (s - 1)) - (v & s)


def adrp_page(pc, w):
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = se((immhi << 2) | immlo, 21)
    return (pc & ~0xFFF) + (imm << 12)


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


if containers:
    print("\n=== A2. code refs to containers ===")
    refs = scan_refs(set(containers))
    for pc in sorted(refs):
        print(f"   {pc:#x} ({m.symbol_at(pc)}) -> {[hex(a) for a in refs[pc]]}")

print("\n=== B. all adrp -> cstring pages, wide windows ===")
want_pages = {0x1000A4000, 0x10009F000, 0x1000A5000}
for i in range(n - 1):
    w = words[i]
    if (w & 0x9F000000) != 0x90000000:
        continue
    pc = text_va + i * 4
    pg = adrp_page(pc, w)
    if pg not in want_pages:
        continue
    # only show windows whose later instructions touch our cstring addrs
    win = text_bytes[i * 4:i * 4 + 48]
    addrs_hit = []
    for ins in md.disasm(win, pc):
        if ins.mnemonic in ("add", "ldr") and "0x" in ins.op_str:
            pass
    # crude: compute possible add targets within window
    ws = struct.unpack_from("<12I", text_bytes, i * 4)
    show = False
    for k in range(1, 11):
        w2 = ws[k]
        if (w2 & 0xFFC00000) == 0x91000000:
            imm12 = (w2 >> 10) & 0xFFF
            sh = (w2 >> 22) & 1
            tgt = pg + (imm12 << (12 if sh else 0))
            if tgt in CSTRS:
                show = True
                addrs_hit.append((pc + k * 4, tgt))
        if (w2 & 0xFFC00000) == 0xF9400000:
            imm12 = (w2 >> 10) & 0xFFF
            tgt = pg + (imm12 << 3)
            if tgt in CSTRS:
                show = True
                addrs_hit.append((pc + k * 4, tgt))
    if show:
        print(f"\nadrp @ {pc:#x} -> {pg:#x} ({m.symbol_at(pc)}) hits={addrs_hit}")
        for ins in md.disasm(win, pc):
            mark = ""
            for a, t in addrs_hit:
                if ins.address == a:
                    mark = f"  <-- {CSTRS[t]}"
            print(f"    {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}{mark}")

# also: enumerate ALL adrp->0x1000a4000 sites regardless (only 9)
print("\n=== B2. every adrp -> 0x1000a4000 ===")
for i in range(n - 1):
    w = words[i]
    if (w & 0x9F000000) != 0x90000000:
        continue
    pc = text_va + i * 4
    if adrp_page(pc, w) == 0x1000A4000:
        print(f"   {pc:#x} ({m.symbol_at(pc)})")
