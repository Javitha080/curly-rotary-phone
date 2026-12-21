"""For every caller of data_ark_set_attr (0x10000eb30), simulate register
values through the window: adrp+add addresses, ldr from those addresses
(reads chained-fixup qword -> cfstring), mov #imm / NULL.

usage: python ld_attrcallers2.py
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


def fmt(val) -> str:
    if val is None:
        return "?"
    if isinstance(val, str):
        return val
    if isinstance(val, int):
        r = resolve(val)
        return r if r else f"{val:#x}"
    return str(val)


def simulate(pc: int) -> tuple[str, str, str, str, list[str]]:
    start = max(text_va, pc - 0x80)
    off = m.vm_to_off(start)
    blob = data[off:off + (pc - start) + 4]
    insns = list(md.disasm(blob, start))
    # reg -> None(unknown) | str(label) | int(addr/const)
    regs: dict[str, object] = {}
    for ins in insns:
        if ins.address == pc:
            break  # read args BEFORE processing the call itself
        mn, op = ins.mnemonic, ins.op_str
        if mn == "adrp":
            try:
                rd = op.split(",")[0].strip()
                tgt = int(op.split(", ")[1].lstrip("#"), 16)
                regs[rd] = tgt
            except Exception:
                pass
        elif mn == "add":
            try:
                parts = [p.strip() for p in op.split(",")]
                if len(parts) == 3:
                    rd, rn, imm = parts
                    base = regs.get(rn)
                    if isinstance(base, int) and imm.startswith("#"):
                        v = int(imm[1:], 16) if "0x" in imm else int(imm)
                        sh = ", lsl #12" in op
                        regs[rd] = base + (v << 12 if sh else v)
                    else:
                        regs.pop(rd, None)
                else:
                    regs.pop(parts[0], None)
            except Exception:
                pass
        elif mn == "ldr":
            try:
                parts = [p.strip() for p in op.split(",")]
                rd = parts[0]
                mem = ",".join(parts[1:])
                # [xn] or [xn, #imm]
                inner = mem.strip("[] ")
                if "," in inner:
                    b, imm_s = [x.strip() for x in inner.split(",", 1)]
                else:
                    b, imm_s = inner, "#0"
                base = regs.get(b)
                imm = 0
                if imm_s.startswith("#"):
                    imm = int(imm_s[1:], 16) if "0x" in imm_s else int(imm_s[1:])
                if isinstance(base, int):
                    addr = base + imm
                    try:
                        o = m.vm_to_off(addr)
                        v = struct.unpack_from("<Q", data, o)[0]
                        d = dec(v)
                        s = cfstr_at(d)
                        regs[rd] = f'"{s}"' if s else (d if 0x100000000 <= d < 0x100200000 else f"[{addr:#x}]={v:#x}")
                    except Exception:
                        regs[rd] = f"[{addr:#x}]"
                else:
                    regs.pop(rd, None)
            except Exception:
                pass
        elif mn == "mov":
            try:
                parts = [p.strip() for p in op.split(",")]
                if len(parts) == 2:
                    rd, val = parts
                    if val == "#0":
                        regs[rd] = "NULL"
                    elif val.startswith("#"):
                        regs[rd] = val
                    elif val in ("x0", "x1", "x2", "x3", "x19", "x20", "x21", "x22", "x23", "x24", "x25"):
                        regs[rd] = regs.get(val)
                    else:
                        regs.pop(rd, None)
            except Exception:
                pass
        elif mn in ("ldp", "ldrsw"):
            # ldp xd, xn, [xk, #imm] — drop both
            try:
                parts = [p.strip() for p in op.split(",")]
                regs.pop(parts[0], None)
                regs.pop(parts[1], None)
            except Exception:
                pass
        elif mn in ("cbz", "cbnz", "b", "b.eq", "b.ne", "b.hi", "b.lo", "b.cc", "b.cs",
                    "b.ge", "b.lt", "b.gt", "b.le", "b.pl", "b.mi", "tbz", "tbnz", "bl"):
            # bl clobbers x0-x18 except we only care about args set BEFORE the call
            if mn == "bl":
                for r in ("x0", "x1", "x2", "x3", "x4", "x5"):
                    regs.pop(r, None)
        if ins.address == pc:
            break
    x0, x1, x2, x3 = (regs.get("x0"), regs.get("x1"), regs.get("x2"), regs.get("w3", regs.get("x3")))
    return fmt(x0), fmt(x1), fmt(x2), fmt(x3), insns


rows = []
for pc in callers:
    x0, x1, x2, w3, insns = simulate(pc)
    rows.append((pc, x0, x1, x2, w3, insns))

# print type=1 registrations (the SetProhibited denylist)
print("### w3=#1 registrations (SetProhibited denylist):")
for pc, x0, x1, x2, w3, insns in rows:
    if w3 == "#1":
        print(f"  {pc:#x}: set_attr(ark, x1={x1}, x2={x2}, 1)")

print("\n### any row mentioning purplebuddy/Setup:")
for pc, x0, x1, x2, w3, insns in rows:
    blob = f"{x1} {x2}"
    if "purplebuddy" in blob.lower() or "Setup" in blob:
        print(f"  {pc:#x}: x1={x1} x2={x2} w3={w3}")

print("\n### all rows (compact):")
for pc, x0, x1, x2, w3, insns in rows:
    print(f"  {pc:#x}: x1={x1} x2={x2} w3={w3}")
