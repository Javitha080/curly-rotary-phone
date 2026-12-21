"""Find direct `bl`/`b` callers of target VA(s) in a thin arm64 Mach-O.

usage: py find_bl.py <macho> <target_hex_va> [target...]
"""
from __future__ import annotations

import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_IMM

sys.path.insert(0, "lab/tools")
import fastdis  # noqa: E402


def main(argv):
    path = argv[1]
    targets = {int(x, 16) for x in argv[2:]}
    d, secs = fastdis.sections(path)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    md.skipdata = True
    hits: dict[int, list[int]] = {t: [] for t in targets}
    for s in secs:
        if s.seg != "__TEXT" or s.name not in ("__text", "__text_exec"):
            continue
        code = d[s.offset:s.offset + s.size]
        for insn in md.disasm(code, s.addr):
            if insn.id == 0:
                continue
            if insn.mnemonic not in ("bl", "b"):
                continue
            ops = insn.operands
            if len(ops) == 1 and ops[0].type == ARM64_OP_IMM and ops[0].imm in targets:
                hits[ops[0].imm].append(insn.address)
    for t in sorted(targets):
        print(f"target {t:#x}: {len(hits[t])} hits")
        for a in hits[t]:
            print(f"  {a:#x}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
