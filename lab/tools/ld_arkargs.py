"""Decode raw table qwords at 0x1000bd5c0+, ark_composite_key (0x10000e1bc)
and _data_ark_set_attr_nolock (0x10000e2ec) to settle arg order,
plus find the function start containing 0x100011b84.

usage: python ld_arkargs.py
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


def dec(v: int) -> int:
    return (v & 0xFFFFFFFF) | TEXT_BASE


def cfstr_at(va: int) -> str | None:
    try:
        off = m.vm_to_off(va)
        isa, flags, ptr, ln = struct.unpack_from("<QQQQ", data, off)
        if flags in (0x7C8, 0x7C0, 0x7CC) and 0 < ln < 400:
            return read_cstr(dec(ptr))
    except Exception:
        return None
    return None


# 1) raw qwords in table area
print("=== raw qwords 0x1000bd5b0..0x1000bd660 ===")
for va in range(0x1000BD5B0, 0x1000BD660, 8):
    off = m.vm_to_off(va)
    v = struct.unpack_from("<Q", data, off)[0]
    d = dec(v)
    s = cfstr_at(d)
    tag = f' -> CFSTR("{s}")' if s else ""
    print(f"  {va:#x}: raw={v:#x} dec={d:#x}{tag}")


def se(v, b):
    s = 1 << (b - 1)
    return (v & (s - 1)) - (v & s)


def adrp_page(pc, w):
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = se((immhi << 2) | immlo, 21)
    return (pc & ~0xFFF) + (imm << 12)


def resolve(addr: int) -> str:
    s = cfstr_at(addr)
    if s:
        return f'CFSTR("{s}")'
    c = read_cstr(addr)
    if c and all(32 <= ord(ch) < 127 for ch in c[:40]):
        return f'CSTR("{c[:60]}")'
    return ""


def disasm(start: int, end: int) -> None:
    off = m.vm_to_off(start)
    blob = data[off:off + (end - start)]
    insns = list(md.disasm(blob, start))
    adrp_val: dict[int, int] = {}
    for ins in insns:
        if ins.mnemonic == "adrp":
            try:
                adrp_val[ins.address] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                pass
    for k, ins in enumerate(insns):
        ann = ""
        if ins.mnemonic == "add" and k > 0:
            prev = insns[k - 1]
            if prev.mnemonic == "adrp" and prev.address in adrp_val:
                try:
                    parts = [p.strip() for p in ins.op_str.split(",")]
                    rn, imm = parts[1], parts[2]
                    if rn == prev.op_str.split(",")[0].strip() and imm.startswith("#"):
                        v = int(imm[1:], 16) if "0x" in imm else int(imm)
                        sh = ", lsl #12" in ins.op_str
                        tgt = adrp_val[prev.address] + (v << 12 if sh else v)
                        r = resolve(tgt)
                        ann = f"  ; {r} @ {tgt:#x}" if r else f"  ; {tgt:#x}"
                except Exception:
                    pass
        print(f"  {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}{ann}")


print("\n=== ark_composite_key @ 0x10000e1bc ===")
disasm(0x10000E1BC, 0x10000E240)

print("\n=== _data_ark_set_attr_nolock @ 0x10000e2ec ===")
disasm(0x10000E2EC, 0x10000E3AC)

# 3) find function start containing 0x100011b84: scan back for pacibsp/sub sp prologue
print("\n=== prologue search before 0x100011b84 ===")
text = next(s for s in m.sections if s["name"] == "__text")
text_off = text.get("offset") or m.vm_to_off(text["addr"])
blob = data[text_off:text_off + text["size"]]
base = text["addr"]
# look for pacibsp (0xd503233f) in 0x100011900..0x100011b84
for va in range(0x100011900, 0x100011B84, 4):
    o = m.vm_to_off(va)
    w = struct.unpack_from("<I", data, o)[0]
    if w == 0xD503233F:
        print(f"  pacibsp @ {va:#x}")
