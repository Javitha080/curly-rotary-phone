"""Fast single-pass ADRP+ADD xref scanner for several string ranges.

usage: python strx.py <macho> <lo-hi> [lo-hi ...]
"""
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, "lab/tools")
from macho_tool import MachO  # noqa: E402


def main(argv):
    m = MachO(argv[1])
    targets = []
    for a in argv[2:]:
        lo, hi = a.split("-")
        targets.append((int(lo, 0), int(hi, 0)))

    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    md.skipdata = True

    def hit(v):
        for lo, hi in targets:
            if lo <= v <= hi:
                return (lo, hi)
        return None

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
                    h = hit(v)
                    if h and ops[2].imm < 0x100000:
                        print(f"{insn.address:#x} -> {v:#x}")
                        hits += 1
                    vals[rd] = v
                else:
                    vals.pop(rd, None)
                rw.discard(rd)
            elif mn in ("ldr", "ldrb", "ldrh", "ldrsw", "ldur") and len(ops) == 2 and ops[0].type == 1 and ops[1].type == 3:
                rd = canon(insn.reg_name(ops[0].reg))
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
            if mn.startswith("bl") or mn in ("blr", "blraa", "blrab", "braa", "brab"):
                for r in list(vals):
                    if r.startswith("x") and r[1:].isdigit() and int(r[1:]) < 19:
                        vals.pop(r, None)
            for r in rw:
                vals.pop(r, None)
            if mn in ("ret", "retab", "br", "braa", "brab"):
                vals.clear()
    print(f"total hits: {hits}")


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
