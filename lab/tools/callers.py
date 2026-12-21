"""List BL/B call sites to target VAs in a thin arm64 Mach-O.

usage: py callers.py <macho> <va> [va...]
"""
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_IMM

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
        if s["name"] in ("__cstring", "__const"):
            continue
        code = m.data[s["offset"]:s["offset"] + s["size"]]
        for insn in md.disasm(code, s["addr"]):
            if insn.id == 0:
                continue
            if insn.mnemonic in ("bl", "b") and len(insn.operands) == 1 and insn.operands[0].type == ARM64_OP_IMM:
                t = insn.operands[0].imm
                if t in targets:
                    print(f"{insn.address:#x} -> {t:#x}")
                    hits += 1
    print(f"total hits: {hits}")


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
