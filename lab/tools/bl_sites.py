"""List direct branch sites (bl/b) to a VA in a thin arm64 Mach-O."""
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_IMM

sys.path.insert(0, "lab/tools")
from macho_tool import MachO  # noqa: E402


def main(argv):
    m = MachO(argv[1])
    target = int(argv[2], 0)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    md.skipdata = True
    for s in m.sections:
        if s["seg"] not in ("__TEXT", "__TEXT_EXEC") or not s["size"]:
            continue
        code = m.data[s["offset"]:s["offset"] + s["size"]]
        for insn in md.disasm(code, s["addr"]):
            if insn.id == 0 or insn.mnemonic not in ("bl", "b"):
                continue
            ops = insn.operands
            if len(ops) == 1 and ops[0].type == ARM64_OP_IMM and ops[0].imm == target:
                print(f"{insn.address:#x} {insn.mnemonic} {s['seg']},{s['name']}")


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
