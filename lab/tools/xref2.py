"""Data-flow-aware adrp/add and literal-pool xref scanner for arm64 Mach-O.

usage: py xref2.py <macho> <va-or-lo-hi> ...
Args may be a single VA or 'lo-hi' range. Tracks exact 64-bit constants per
register, clears registers written by each instruction (via capstone
regs_access), and clears x0-x18 at calls.
"""
import re
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, "lab/tools")
from macho_tool import MachO  # noqa: E402


def parse_targets(args):
    ts = []
    for a in args:
        if "-" in a:
            lo, hi = a.split("-")
            ts.append((int(lo, 0), int(hi, 0)))
        else:
            v = int(a, 0)
            ts.append((v, v))
    return ts


def hit(v, ts):
    for lo, hi in ts:
        if lo <= v <= hi:
            return (lo, hi)
    return None


def main(argv):
    m = MachO(argv[1])
    targets = parse_targets(argv[2:])
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    md.skipdata = True

    X0_18 = {f"x{i}" for i in range(19)} | {f"w{i}" for i in range(19)}

    def canon(r):
        if r.startswith("w") and r[1:].isdigit():
            return "x" + r[1:]
        return r

    hits = 0
    for s in m.sections:
        if s["seg"] not in ("__TEXT", "__TEXT_EXEC") or not s["size"]:
            continue
        if s["name"] in ("__cstring", "__const"):
            continue
        code = m.data[s["offset"]:s["offset"] + s["size"]]
        vals = {}
        for insn in md.disasm(code, s["addr"]):
            if insn.id == 0:
                vals.clear()
                continue
            ops = insn.operands
            mn = insn.mnemonic
            rw = None
            try:
                _r, w = insn.regs_access()
                rw = {canon(insn.reg_name(r)) for r in w}
            except Exception:
                rw = set()
            if mn == "adrp" and len(ops) == 2 and ops[0].type == 1 and ops[1].type == 2:
                rd = canon(insn.reg_name(ops[0].reg))
                vals[rd] = ops[1].imm
                rw.discard(rd)
            elif mn == "add" and len(ops) == 3 and ops[0].type == 1 and ops[1].type == 1 and ops[2].type == 2:
                rd = canon(insn.reg_name(ops[0].reg))
                rs = canon(insn.reg_name(ops[1].reg))
                if rs in vals:
                    v = vals[rs] + ops[2].imm
                    h = hit(v, targets)
                    if h and ops[2].imm < 0x100000:  # skip stack/struct offsets
                        print(f"{insn.address:#x} add -> {v:#x}")
                        hits += 1
                    vals[rd] = v
                else:
                    vals.pop(rd, None)
                rw.discard(rd)
            elif mn in ("ldr", "ldrb", "ldrh", "ldrsw", "ldur") and len(ops) == 2 and ops[0].type == 1 and ops[1].type == 3:
                rd = canon(insn.reg_name(ops[0].reg))
                mem = ops[1].mem
                base = canon(insn.reg_name(mem.base)) if mem.base else None
                if base in vals and not mem.index:
                    a = vals[base] + mem.disp
                    h = hit(a, targets)
                    if h and rd not in rw:  # not writeback
                        print(f"{insn.address:#x} ldr [{a:#x}] -> {h[0]:#x}..{h[1]:#x}")
                        hits += 1
                    # literal-pool pointer load from __TEXT const
                    if not mem.index and rd != base and mn == "ldr":
                        b = m.read(a, 8)
                        if b:
                            q = struct.unpack("<Q", b)[0]
                            cand = None
                            if (q >> 63) & 1:
                                cand = 0x100000000 + (q & 0xFFFFFFFF)
                            if cand and hit(cand, targets):
                                print(f"{insn.address:#x} ldr-lit [{a:#x}] -> {cand:#x}")
                                hits += 1
                vals.pop(rd, None)
                rw.discard(rd)
            elif mn in ("mov", "movz") and len(ops) == 2 and ops[0].type == 1 and ops[1].type == 2:
                rd = canon(insn.reg_name(ops[0].reg))
                vals[rd] = ops[1].imm
                rw.discard(rd)
            elif mn == "mov" and len(ops) == 2 and ops[0].type == 1 and ops[1].type == 1:
                rd = canon(insn.reg_name(ops[0].reg))
                rs = canon(insn.reg_name(ops[1].reg))
                if rs in vals:
                    vals[rd] = vals[rs]
                else:
                    vals.pop(rd, None)
                rw.discard(rd)
            # clear written regs
            if mn.startswith("bl") or mn in ("blr", "blraa", "blrab", "braa", "brab"):
                for r in list(vals):
                    if r in X0_18:
                        vals.pop(r, None)
            for r in rw:
                vals.pop(r, None)
            if mn in ("ret", "retab", "br", "braa", "brab"):
                vals.clear()
    print(f"total hits: {hits}")


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
