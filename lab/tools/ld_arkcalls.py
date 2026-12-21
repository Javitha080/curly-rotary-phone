"""Find every caller of the data_ark attr functions to locate the
population site of attr type 1 (SetProhibited denylist).

Functions of interest:
  0x10000e2ec  _data_ark_set_attr_nolock
  0x10000edf8  data_ark_has_attr
  0x10000eb30  ? (called with domain/key/type 2,3,4 from watch region)
  0x10000e3ac  data_ark_set_int
plus any wrapper whose name contains data_ark_set_attr.

usage: python ld_arkcalls.py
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

m = M.MachO(str(BIN))
data = m.data
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.skipdata = True

cstr_sec = next(s for s in m.sections if s["name"] == "__cstring")
cstr_va = cstr_sec["addr"]
cstr_off = cstr_sec.get("offset") or m.vm_to_off(cstr_va)


def read_cstr(va: int) -> str:
    if not (cstr_va <= va < cstr_va + cstr_sec["size"]):
        return ""
    i = va - cstr_va
    try:
        end = data.index(b"\x00", cstr_off + i)
    except ValueError:
        return ""
    return data[cstr_off + i:end].decode("utf-8", "replace")


text = next(s for s in m.sections if s["name"] == "__text")
text_va = text["addr"]
text_off = text.get("offset") or m.vm_to_off(text_va)
text_bytes = data[text_off:text_off + text["size"]]
n = len(text_bytes) // 4
words = struct.unpack_from("<%dI" % n, text_bytes, 0)

TARGETS = {
    0x10000E2EC: "_data_ark_set_attr_nolock",
    0x10000EDF8: "data_ark_has_attr",
    0x10000EB30: "fn_0eb30(domain,key,type234)",
    0x10000E3AC: "data_ark_set_int",
    0x10000E1BC: "ark_composite_key?",
    0x10000E240: "_data_ark_has_attr_nolock",
}


def se(v, b):
    s = 1 << (b - 1)
    return (v & (s - 1)) - (v & s)


def adrp_page(pc, w):
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = se((immhi << 2) | immlo, 21)
    return (pc & ~0xFFF) + (imm << 12)


# also resolve adrp+add context for each call (to see args)
def annotate_window(pc: int) -> list[str]:
    start = max(text_va, pc - 0x30)
    off = m.vm_to_off(start)
    blob = data[off:off + 0x50]
    out = []
    for ins in md.disasm(blob, start):
        mark = " <<<" if ins.address == pc else ""
        out.append(f"      {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}{mark}")
    return out


calls: dict[int, list[int]] = {}
for i in range(n - 1):
    w = words[i]
    if (w & 0xFC000000) != 0x94000000:  # bl
        continue
    imm26 = w & 0x3FFFFFF
    if imm26 & 0x2000000:
        imm26 -= 0x4000000
    pc = text_va + i * 4
    tgt = pc + imm26 * 4
    if tgt in TARGETS:
        calls.setdefault(tgt, []).append(pc)

for tgt in sorted(TARGETS):
    cs = calls.get(tgt, [])
    print(f"\n=== {TARGETS[tgt]} @ {tgt:#x}: {len(cs)} callers")
    for pc in cs:
        print(f"  caller {pc:#x} ({m.symbol_at(pc) or '?'})")
        for line in annotate_window(pc):
            print(line)
