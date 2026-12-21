"""Generic string-xref for lockdownd: find every code site referencing a
cstring (directly or via its __cfstring wrapper) and disassemble around it.

Purpose: the SetValue denylist raises SetProhibitedError for SetupDone /
SetupFinishedAllSteps.  Both strings occur exactly once (in the buddy watch
cluster at file off ~0x0a4b6d), so whoever compares them is the denylist
(or the watch registration) -- find it, decode the branch.

Refs come in two shapes on arm64 iOS:
  adrp+add  -> char* (C string, e.g. os_log format)
  adrp+add / adrp+ldr -> __cfstring object in __DATA_CONST
                          (obj = {isa, flags, cstr_ptr, length})

Read-only.  usage: python ld_xref.py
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
    b"SetupState",
    b"%@ attempting to set",
    b"Buddy has not completed",
]

m = M.MachO(str(BIN))
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.skipdata = True

print("sections:")
text_sec = None
cstr_sec = None
for s in m.sections:
    print("   ", {k: s.get(k) for k in ("name", "seg", "addr", "size", "offset")
                   if k in s})
    if s.get("name") == "__text":
        text_sec = s
    if s.get("name") == "__cstring":
        cstr_sec = s

if text_sec is None or cstr_sec is None:
    raise SystemExit("missing __text or __cstring section")

text_va = text_sec["addr"]
text_size = text_sec["size"]
text_off = text_sec.get("offset")
if text_off is None:
    text_off = m.vm_to_off(text_va)
text_bytes = m.data[text_off:text_off + text_size]

cstr_va = cstr_sec["addr"]
cstr_off = cstr_sec.get("offset")
if cstr_off is None:
    cstr_off = m.vm_to_off(cstr_va)
cstr_bytes = m.data[cstr_off:cstr_off + cstr_sec["size"]]


def find_cstr(target: bytes) -> int | None:
    i = cstr_bytes.find(target)
    if i < 0:
        return None
    # confirm it starts a string (previous byte NUL) to avoid mid-string hits
    if i > 0 and cstr_bytes[i - 1] != 0:
        # allow mid-string only if it is our exact key boundary; still return
        pass
    return cstr_va + i


def find_cfstring(cstr: int) -> list[int]:
    """scan __DATA_CONST-ish sections for qword == cstr (obj.ptr at +16)."""
    out = []
    for s in m.sections:
        nm = s.get("name", "")
        if not nm.startswith("__cfstring"):
            continue
        off = s.get("offset")
        if off is None:
            off = m.vm_to_off(s["addr"])
        blob = m.data[off:off + s["size"]]
        for i in range(0, len(blob) - 7, 8):
            if struct.unpack_from("<Q", blob, i)[0] == cstr:
                out.append(s["addr"] + i)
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
    """returns {code_addr: [hit_target,...]} for adrp+add/ldr hitting addrs."""
    hits: dict[int, list[int]] = {}
    n = len(text_bytes) // 4
    words = struct.unpack_from("<%dI" % n, text_bytes, 0)
    for i in range(n - 1):
        w = words[i]
        if (w & 0x9F000000) != 0x90000000:  # adrp
            continue
        pc = text_va + i * 4
        page = adrp_target(pc, w)
        w2 = words[i + 1]
        # add immediate (64-bit): 1001 0001 00 sh imm12 Rn Rd
        if (w2 & 0xFFC00000) == 0x91000000:
            imm12 = (w2 >> 10) & 0xFFF
            sh = (w2 >> 22) & 1
            tgt = page + (imm12 << (12 if sh else 0))
            if tgt in addrs:
                hits.setdefault(pc, []).append(tgt)
        # ldr unsigned offset 64-bit: 1111 1001 01 imm12 Rn Rt
        if (w2 & 0xFFC00000) == 0xF9400000:
            imm12 = (w2 >> 10) & 0xFFF
            tgt = page + (imm12 << 3)
            if tgt in addrs:
                hits.setdefault(pc, []).append(tgt)
    return hits


def disasm_window(start: int, count: int = 44) -> None:
    off = m.vm_to_off(start)
    blob = m.data[off:off + count * 4]
    for ins in md.disasm(blob, start):
        sym = m.symbol_at(ins.address) or ""
        ann = ""
        for tok in ("SetupDone", "SetupFinishedAllSteps", "SetupState",
                    "attempting to set", "Buddy has not"):
            if tok.encode() in ins.op_str.encode("utf-8", "ignore"):
                ann = "  <-- " + tok
        print(f"    {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}{ann}"
              f"   {sym}")


for target in TARGETS:
    va = find_cstr(target)
    print(f"\n=== {target.decode(errors='replace')!r} cstring @ "
          f"{va:#x}" if va else f"\n=== {target!r} NOT FOUND")
    if va is None:
        continue
    cfs = find_cfstring(va)
    print(f"    cfstring wrappers: {[hex(x) for x in cfs]}")
    addrs = {va, *cfs}
    refs = scan_refs(addrs)
    print(f"    code refs: {len(refs)}")
    for pc in sorted(refs):
        sym = m.symbol_at(pc) or "?"
        print(f"  ref @ {pc:#x}  ({sym})  -> {[hex(a) for a in refs[pc]]}")
        disasm_window(max(text_va, pc - 0x40), 40)
