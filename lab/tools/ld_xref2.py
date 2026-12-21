"""lockdownd string-xref, fixup-aware.

ld_xref.py v1 found 0 refs because cfstring object pointer fields are
LC_DYLD_CHAINED_FIXUPS-encoded, not raw VAs.  Decode rule established on
this binary: stored 0x80000003f53a8 -> VA = (val & 0xFFFFFFFF) |
0x100000000 (dyld_chained_ptr_bind: low 32 = target vm offset, high bits
= flags; __TEXT vm base = 0x100000000).

Steps:
  1. find cstring VA for each target
  2. find __cfstring objects whose decoded ptr == that VA
  3. scan __text for adrp+add/ldr refs to (a) the cstring VA and (b) the
     cfstring object VA  -> these are raw PC-relative, always scannable
  4. disassemble around each ref; annotate

Read-only.  usage: python ld_xref2.py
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

TARGETS = [
    b"SetupDone",
    b"SetupFinishedAllSteps",
    b"SetProhibited",
    b"attempting to set",
]

TEXT_BASE = 0x100000000

m = M.MachO(str(BIN))
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.skipdata = True

text = next(s for s in m.sections if s["name"] == "__text")
text_va, text_size = text["addr"], text["size"]
text_off = text.get("offset") or m.vm_to_off(text_va)
text_bytes = m.data[text_off:text_off + text_size]

cstr_sec = next(s for s in m.sections if s["name"] == "__cstring")
cstr_va = cstr_sec["addr"]
cstr_off = cstr_sec.get("offset") or m.vm_to_off(cstr_va)
cstr_bytes = m.data[cstr_off:cstr_off + cstr_sec["size"]]


def decode_ptr(val: int) -> int:
    """chained ptr decode per binary rule."""
    return (val & 0xFFFFFFFF) | TEXT_BASE


def find_cstr(target: bytes) -> int | None:
    i = cstr_bytes.find(target)
    return None if i < 0 else cstr_va + i


def find_cfstrings(cstr: int) -> list[int]:
    out = []
    for s in m.sections:
        if not s.get("name", "").startswith("__cfstring"):
            continue
        off = s.get("offset") or m.vm_to_off(s["addr"])
        blob = m.data[off:off + s["size"]]
        for i in range(0, len(blob) - 31, 8):
            ptr = struct.unpack_from("<Q", blob, i)[0]
            if decode_ptr(ptr) == cstr:
                # confirm length field sanity (3rd qword region: +24)
                ln = struct.unpack_from("<Q", blob, i + 24)[0]
                out.append((s["addr"] + i, ln))
    return out


def se(v: int, bits: int) -> int:
    s = 1 << (bits - 1)
    return (v & (s - 1)) - (v & s)


def adrp_target(pc: int, w: int) -> int:
    immlo = (w >> 29) & 0x3
    immhi = (w >> 5) & 0x7FFFF
    imm = se((immhi << 2) | immlo, 21)
    return (pc & ~0xFFF) + (imm << 12)


def scan_refs(addrs: set[int]) -> dict[int, list[int]]:
    hits: dict[int, list[int]] = {}
    n = len(text_bytes) // 4
    words = struct.unpack_from("<%dI" % n, text_bytes, 0)
    for i in range(n - 1):
        w = words[i]
        if (w & 0x9F000000) != 0x90000000:
            continue
        pc = text_va + i * 4
        page = adrp_target(pc, w)
        w2 = words[i + 1]
        if (w2 & 0xFFC00000) == 0x91000000:  # add imm
            imm12 = (w2 >> 10) & 0xFFF
            sh = (w2 >> 22) & 1
            tgt = page + (imm12 << (12 if sh else 0))
            if tgt in addrs:
                hits.setdefault(pc, []).append(tgt)
        if (w2 & 0xFFC00000) == 0xF9400000:  # ldr imm
            imm12 = (w2 >> 10) & 0xFFF
            tgt = page + (imm12 << 3)
            if tgt in addrs:
                hits.setdefault(pc, []).append(tgt)
    return hits


def disasm_window(start: int, count: int = 48) -> None:
    off = m.vm_to_off(start)
    blob = m.data[off:off + count * 4]
    for ins in md.disasm(blob, start):
        sym = m.symbol_at(ins.address) or ""
        print(f"    {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}   {sym}")


for target in TARGETS:
    va = find_cstr(target)
    print(f"\n=== {target.decode(errors='replace')!r} cstring @ "
          f"{va:#x}" if va else f"\n=== {target!r} NOT FOUND")
    if va is None:
        continue
    cfs = find_cfstrings(va)
    print(f"    cfstring wrappers: {[(hex(a), l) for a, l in cfs]}")
    addrs = {va, *(a for a, _ in cfs)}
    refs = scan_refs(addrs)
    print(f"    code refs: {len(refs)}")
    for pc in sorted(refs):
        sym = m.symbol_at(pc) or "?"
        print(f"\n  ref @ {pc:#x}  ({sym})  -> {[hex(a) for a in refs[pc]]}")
        disasm_window(max(text_va, pc - 0x60), 56)
