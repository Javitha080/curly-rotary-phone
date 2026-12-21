"""Find all code references to the options key 'SkipActivationRandomnessCheck'.

Two reference shapes exist in this binary:
  A) adrp+add materialising the *global pointer* 0x1003d16b8, then ldr
     (used by _verify_activation_record to read options[key])
  B) adrp+add materialising the *cfstring object* 0x1003f4568 directly
     (used when the literal is passed to setObject:forKeyedSubscript:)

Usage: python lab/tools/xref_skiprand.py
"""
from __future__ import annotations

import pathlib
import struct
import sys

from capstone import CS_ARCH_ARM64, CS_MODE_ARM, Cs
from capstone.arm64 import ARM64_OP_IMM

sys.path.insert(0, str(pathlib.Path(__file__).parent))
from disasm_mad import load  # noqa: E402

GLOBAL = 0x1003D16B8
CFOBJ = 0x1003F4568
TEXT_VA, TEXT_SIZE = 0x100001780, 0x34CA7C

b, syms, _ = load()


def sym_at(addr: int) -> str:
    best = None
    for va, name in syms:
        if va <= addr:
            best = (va, name)
        else:
            break
    if not best:
        return "?"
    return f"{best[1]}+{addr - best[0]:#x}" if best[0] != addr else best[1]


md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = False
code = b[0x1780:0x1780 + TEXT_SIZE]
insns = list(md.disasm(code, TEXT_VA))

hits: list[tuple[int, str, str]] = []  # (addr, kind, note)
pending_adrp: dict[int, int] = {}  # reg -> page

for i, ins in enumerate(insns):
    if ins.mnemonic == "adrp":
        # compute target page
        ops = ins.op_str.split(",")
        reg = ops[0].strip()
        imm = ops[1].strip()
        try:
            page = int(imm.lstrip("#"), 0)
        except ValueError:
            continue
        pending_adrp[reg] = page
        continue
    if ins.mnemonic == "add":
        try:
            ops = ins.op_str.split(",")
            dst = ops[0].strip()
            src = ops[1].strip()
            imm = int(ops[2].strip().lstrip("#"), 0)
        except (ValueError, IndexError):
            continue
        if src in pending_adrp and imm in (0x6b8,):
            tgt = pending_adrp[src] + imm
            if tgt == GLOBAL:
                # look ahead for ldr (read) or use as arg (set)
                note = "read-key"
                for j in range(i + 1, min(i + 6, len(insns))):
                    if insns[j].mnemonic == "ldr":
                        note = "read-key (ldr)"
                        break
                    if "objectForKeyedSubscript" in insns[j].op_str or insns[j].mnemonic == "bl":
                        note = "used-before-bl"
                        break
                hits.append((ins.address, "GLOBAL", note))
        pending_adrp.pop(src, None)
        pending_adrp[dst] = pending_adrp.get(src, None) if False else None
        pending_adrp.pop(dst, None)
        continue
    if ins.mnemonic in ("bl", "b", "cbz", "cbnz", "tbz", "tbnz", "ret", "retab"):
        pending_adrp.clear()
        continue
    # adrp+add result survives into ldr/str only; clear others conservatively
    if ins.mnemonic not in ("ldr", "str", "ldrb", "mov", "ldrsw"):
        pending_adrp.clear()

# direct cfstring refs: scan for adrp+add with target CFOBJ
pending_adrp.clear()
for i, ins in enumerate(insns):
    if ins.mnemonic == "adrp":
        ops = ins.op_str.split(",")
        reg = ops[0].strip()
        try:
            pending_adrp[reg] = int(ops[1].strip().lstrip("#"), 0)
        except ValueError:
            pass
        continue
    if ins.mnemonic == "add":
        try:
            ops = ins.op_str.split(",")
            src = ops[1].strip()
            imm = int(ops[2].strip().lstrip("#"), 0)
        except (ValueError, IndexError):
            continue
        if src in pending_adrp and pending_adrp[src] + imm == CFOBJ:
            hits.append((ins.address, "CFSTRING", "literal key"))
        pending_adrp.pop(src, None)
        continue
    if ins.mnemonic in ("bl", "b", "cbz", "cbnz", "tbz", "tbnz", "ret", "retab"):
        pending_adrp.clear()

seen = set()
for addr, kind, note in hits:
    key = (addr, kind)
    if key in seen:
        continue
    seen.add(key)
    print(f"{addr:#011x}  {kind:9s} {note:16s}  {sym_at(addr)}")

print(f"\n{len(seen)} hits")
