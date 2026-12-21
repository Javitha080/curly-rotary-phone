"""Annotated disassembler: resolves adrp+add pairs to cstring/cfstring
values inline, so logic reads directly.

usage: python ld_ann.py <start_hex> <end_hex> [binary]
e.g.:  python ld_ann.py 0x10001d800 0x10001df60
       python ld_ann.py 0x10000edf8 0x10000ef80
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


def try_cfstring(va: int) -> str | None:
    try:
        off = m.vm_to_off(va)
        isa, flags, ptr, ln = struct.unpack_from("<QQQQ", data, off)
    except Exception:
        return None
    if flags in (0x7C8, 0x7C0, 0x7CC) and 0 < ln < 400:
        s = read_cstr(dec(ptr))
        if s:
            return f'CFSTR("{s}")'
    return None


def resolve(addr: int) -> str:
    s = try_cfstring(addr)
    if s:
        return s
    c = read_cstr(addr)
    if c and all(32 <= ord(ch) < 127 for ch in c[:40]):
        return f'CSTR("{c[:60]}")'
    return ""


def se(v, b):
    s = 1 << (b - 1)
    return (v & (s - 1)) - (v & s)


def adrp_page(pc, w):
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = se((immhi << 2) | immlo, 21)
    return (pc & ~0xFFF) + (imm << 12)


def disasm(start: int, end: int) -> None:
    off = m.vm_to_off(start)
    blob = data[off:off + (end - start)]
    # precompute adrp results
    insns = list(md.disasm(blob, start))
    adrp_val: dict[int, int] = {}
    for k, ins in enumerate(insns):
        if ins.mnemonic == "adrp":
            try:
                tgt = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
                adrp_val[ins.address] = tgt
            except Exception:
                pass
    for k, ins in enumerate(insns):
        ann = ""
        # add following adrp: resolve target
        if ins.mnemonic in ("add",) and k > 0:
            prev = insns[k - 1]
            if prev.mnemonic == "adrp" and prev.address in adrp_val:
                base = adrp_val[prev.address]
                # parse add xd, xn, #imm  (xn must be adrp's xd)
                try:
                    parts = [p.strip() for p in ins.op_str.split(",")]
                    rd, rn, imm = parts[0], parts[1], parts[2]
                    if rn == prev.op_str.split(",")[0].strip() and imm.startswith("#"):
                        v = int(imm[1:], 16) if "0x" in imm else int(imm)
                        sh = ", lsl #12" in ins.op_str
                        tgt = base + (v << 12 if sh else v)
                        r = resolve(tgt)
                        if r:
                            ann = f"  ; {r} @ {tgt:#x}"
                        else:
                            ann = f"  ; {tgt:#x}"
                except Exception:
                    pass
        if ins.mnemonic == "adrp":
            base = adrp_val.get(ins.address)
            if base is not None:
                # if next is ldr without add, note page
                ann = ann or f"  ; page {base:#x}"
        if ins.mnemonic == "bl" or ins.mnemonic == "b" or ins.mnemonic == "cbz" \
                or ins.mnemonic == "cbnz" or ins.mnemonic == "tbz" \
                or ins.mnemonic == "tbnz" or ins.mnemonic == "b.eq" \
                or ins.mnemonic == "b.ne" or ins.mnemonic.startswith("b."):
            pass
        print(f"  {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}{ann}")


if __name__ == "__main__":
    start = int(sys.argv[1], 16)
    end = int(sys.argv[2], 16)
    disasm(start, end)
