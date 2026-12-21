"""Report code references to one or more string VAs in a thin arm64 Mach-O.

Linear sweep with SKIPDATA, tracks adrp pages per register, resolves
adrp+add / adrp+ldr / adr targets. Prints hit addresses only.

usage: py str_hits.py <macho> <va> [va...]
"""
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_REG, ARM64_OP_IMM, ARM64_OP_MEM

sys.path.insert(0, "lab/tools")
from macho_tool import MachO  # noqa: E402


def main(argv):
    m = MachO(argv[1])
    targets = {int(x, 0) for x in argv[2:]}
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    md.skipdata = True

    hits = 0
    for s in m.sections:
        if s["seg"] not in ("__TEXT", "__TEXT_EXEC") or not s["size"]:
            continue
        code = m.data[s["offset"]:s["offset"] + s["size"]]
        pages = {}
        for insn in md.disasm(code, s["addr"]):
            if insn.id == 0:
                continue
            ops = insn.operands
            mn = insn.mnemonic
            if mn == "adrp" and len(ops) == 2 and ops[0].type == ARM64_OP_REG and ops[1].type == ARM64_OP_IMM:
                pages[insn.reg_name(ops[0].reg)] = ops[1].imm
            elif mn == "add" and len(ops) == 3 and ops[0].type == ARM64_OP_REG and ops[1].type == ARM64_OP_REG and ops[2].type == ARM64_OP_IMM:
                base = insn.reg_name(ops[1].reg)
                if base in pages:
                    t = pages[base] + ops[2].imm
                    if t in targets:
                        print(f"{insn.address:#x} add -> {t:#x}")
                        hits += 1
            elif mn == "ldr" and len(ops) == 2 and ops[0].type == ARM64_OP_REG and ops[1].type == ARM64_OP_MEM:
                mem = ops[1].mem
                base = insn.reg_name(mem.base)
                if base in pages:
                    t = pages[base] + mem.disp
                    if t in targets:
                        print(f"{insn.address:#x} ldr -> {t:#x}")
                        hits += 1
            elif mn == "adr" and len(ops) == 2 and ops[0].type == ARM64_OP_REG and ops[1].type == ARM64_OP_IMM:
                if ops[1].imm in targets:
                    print(f"{insn.address:#x} adr -> {ops[1].imm:#x}")
                    hits += 1
    print(f"total hits: {hits}")


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
