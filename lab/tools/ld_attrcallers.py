"""For every caller of data_ark_set_attr (0x10000eb30), walk back up to
24 instructions resolving adrp+add to strings, and print (x1, x2, w3)
args. Filter highlights: purplebuddy / Setup* / type values.

usage: python ld_attrcallers.py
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


def resolve(addr: int) -> str:
    s = cfstr_at(addr)
    if s is not None:
        return f'"{s}"'
    c = read_cstr(addr)
    if c and all(32 <= ord(ch) < 127 for ch in c[:40]):
        return f'c"{c[:50]}"'
    return ""


def se(v, b):
    s = 1 << (b - 1)
    return (v & (s - 1)) - (v & s)


def adrp_page(pc, w):
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = se((immhi << 2) | immlo, 21)
    return (pc & ~0xFFF) + (imm << 12)


text = next(s for s in m.sections if s["name"] == "__text")
text_off = text.get("offset") or m.vm_to_off(text["addr"])
text_bytes = data[text_off:text_off + text["size"]]
n = len(text_bytes) // 4
words = struct.unpack_from("<%dI" % n, text_bytes, 0)
text_va = text["addr"]

TARGET = 0x10000EB30

# collect caller pcs
callers = []
for i in range(n - 1):
    w = words[i]
    if (w & 0xFC000000) != 0x94000000:
        continue
    imm26 = w & 0x3FFFFFF
    if imm26 & 0x2000000:
        imm26 -= 0x4000000
    pc = text_va + i * 4
    if pc + imm26 * 4 == TARGET:
        callers.append(pc)

print(f"{len(callers)} callers of data_ark_set_attr")

# for each caller, disasm window before, track register values
for pc in callers:
    start = max(text_va, pc - 0x60)
    off = m.vm_to_off(start)
    blob = data[off:off + (pc - start) + 4]
    insns = list(md.disasm(blob, start))
    # simulate simple regs: x0..x3 / w3
    regs: dict[str, str] = {}
    adrp_reg: dict[str, int] = {}
    out: list[str] = []
    for ins in insns:
        line = f"{ins.mnemonic} {ins.op_str}"
        if ins.mnemonic == "adrp":
            try:
                rd = ins.op_str.split(",")[0].strip()
                tgt = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
                adrp_reg[rd] = tgt
                regs[rd] = f"page({tgt:#x})"
            except Exception:
                pass
        elif ins.mnemonic == "add":
            try:
                parts = [p.strip() for p in ins.op_str.split(",")]
                rd, rn, imm = parts
                if rn in adrp_reg and imm.startswith("#"):
                    v = int(imm[1:], 16) if "0x" in imm else int(imm)
                    sh = ", lsl #12" in ins.op_str
                    tgt = adrp_reg[rn] + (v << 12 if sh else v)
                    r = resolve(tgt)
                    regs[rd] = r if r else f"{tgt:#x}"
                    adrp_reg[rd] = tgt
            except Exception:
                pass
        elif ins.mnemonic == "mov":
            try:
                parts = [p.strip() for p in ins.op_str.split(",")]
                rd, val = parts
                if val == "#0":
                    regs[rd] = "NULL"
                elif val.startswith("#"):
                    regs[rd] = val
                else:
                    regs.pop(rd, None)
            except Exception:
                pass
        elif ins.mnemonic in ("ldr", "ldp"):
            # ldr xd, [xn, #imm] -> record base
            try:
                rd = ins.op_str.split(",")[0].strip()
                regs.pop(rd, None)
            except Exception:
                pass
        if ins.address == pc:
            break
    x1 = regs.get("x1", "?")
    x2 = regs.get("x2", "?")
    w3 = regs.get("w3", regs.get("x3", "?"))
    x0 = regs.get("x0", "?")
    # only print interesting: domain-ish strings or type 1
    interesting = (
        "purplebuddy" in str(x1).lower()
        or "purplebuddy" in str(x2).lower()
        or "Setup" in str(x1)
        or "Setup" in str(x2)
        or w3 in ("#1", "1")
    )
    if interesting:
        print(f"\ncaller {pc:#x} ({m.symbol_at(pc) or '?'})")
        print(f"   x0={x0}  x1={x1}  x2={x2}  w3={w3}")
        for ins in insns[-14:]:
            mark = "  <<<" if ins.address == pc else ""
            print(f"     {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}{mark}")
