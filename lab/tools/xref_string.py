"""Find code references to a string in a thin arm64 Mach-O.

Handles direct ADRP+ADD (or ADR) materialisation and pointer-slot indirection
(ADRP+LDR from __DATA_CONST), with capstone operand details. Prints the
disassembly of the enclosing function head for every hit.

Usage: py xref_string.py <macho> <file_offset> [window]
"""
from __future__ import annotations

import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_REG, ARM64_OP_IMM, ARM64_OP_MEM

sys.path.insert(0, "lab/tools")
from macho_tool import MachO, fmt  # noqa: E402

CODE_SEGS = ("__TEXT", "__TEXT_EXEC")


def file_to_va(m: MachO, off: int):
    for s in m.sections:
        if s["offset"] <= off < s["offset"] + s["size"]:
            return s["addr"] + (off - s["offset"]), s
    return None, None


def va_to_file(m: MachO, va: int) -> int | None:
    for s in m.sections:
        if s["addr"] <= va < s["addr"] + s["size"]:
            return s["offset"] + (va - s["addr"])
    return None


def pointer_slots(m: MachO, target_va: int) -> list[int]:
    needle = struct.pack("<Q", target_va)
    slots = []
    i = m.data.find(needle)
    while i >= 0:
        va, _sect = file_to_va(m, i)
        if va is not None:
            slots.append(va)
        i = m.data.find(needle, i + 1)
    return slots


def collect(rows, page_map: dict[str, int]):
    """Yield (addr, insn, kind, target) for adrp+add / adrp+ldr pairs."""
    out = []
    for insn in rows:
        if insn.id == 0:  # SKIPDATA pseudo-instruction, no operands
            continue
        mnem = insn.mnemonic
        ops = insn.operands
        if mnem == "adrp" and len(ops) == 2 and ops[0].type == ARM64_OP_REG and ops[1].type == ARM64_OP_IMM:
            page_map[insn.reg_name(ops[0].reg)] = ops[1].imm
        elif mnem in ("add", "ldr") and len(ops) >= 2 and ops[0].type == ARM64_OP_REG:
            dst = insn.reg_name(ops[0].reg)
            if mnem == "add":
                if ops[1].type == ARM64_OP_REG and ops[2].type == ARM64_OP_IMM if len(ops) == 3 else False:
                    base = insn.reg_name(ops[1].reg)
                    if base in page_map:
                        out.append((insn.address, insn, "add", page_map[base] + ops[2].imm))
            else:
                mem = ops[1]
                if mem.type == ARM64_OP_MEM:
                    base = insn.reg_name(mem.mem.base)
                    if base in page_map:
                        addr = page_map[base] + mem.mem.disp
                        out.append((insn.address, insn, "ldr", addr))
            page_map.pop(dst, None) if mnem == "add" else None
        elif mnem == "adr" and len(ops) == 2 and ops[0].type == ARM64_OP_REG and ops[1].type == ARM64_OP_IMM:
            out.append((insn.address, insn, "adr", ops[1].imm))
    return out


def main(argv) -> int:
    m = MachO(argv[1])
    off = int(argv[2], 0)
    window = int(argv[3]) if len(argv) > 3 else 160
    vaddr, sect = file_to_va(m, off)
    if vaddr is None:
        print("offset not in any section")
        return 1
    print(f"string file_off={off:#x} va={vaddr:#x} section={sect['seg']},{sect['name']}")

    slots = pointer_slots(m, vaddr)
    print("pointer slots:", [hex(s) for s in slots][:10])

    hits = []
    for s in m.sections:
        if s["seg"] not in CODE_SEGS or not (s["size"]):
            continue
        code = m.data[s["offset"]:s["offset"] + s["size"]]
        md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
        md.detail = True
        md.skipdata = True
        page_map: dict[str, int] = {}
        try:
            insns = list(md.disasm(code, s["addr"]))
        except Exception as exc:  # noqa: BLE001
            print(f"disasm {s['seg']},{s['name']} failed: {exc}")
            continue
        for addr, insn, kind, target in collect(insns, page_map):
            if target == vaddr:
                hits.append((addr, insn, kind, "direct"))
            elif target in slots:
                hits.append((addr, insn, kind, f"slot {target:#x}"))

    print(f"xrefs: {len(hits)}")
    syms = sorted((v, n) for (n, _t, _s, _d, v) in m.symbols if v)
    for addr, insn, kind, how in hits:
        enc = None
        for v, n in syms:
            if v <= addr:
                enc = (v, n)
            else:
                break
        start = enc[0] if enc and addr - enc[0] < 0x4000 else max(0, addr - 0x60)
        label = enc[1] if enc else "?"
        print(f"\n; hit {addr:#x} {kind} ({how}) encloses={label} @ {start:#x}")
        print(fmt(m, [ (i.address, i.mnemonic, i.op_str, i.bytes.hex()) for i in
                       Cs(CS_ARCH_ARM64, CS_MODE_ARM).disasm(
                           m.read(start, min(window, 400) * 4), start) ]))
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
