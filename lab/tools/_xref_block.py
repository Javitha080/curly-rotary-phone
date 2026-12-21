"""Branch/call xrefs to a set of target VAs (b/bl/cbz/... imm operands)."""
from __future__ import annotations

import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import ma_xref as X  # noqa: E402
from capstone.arm64 import ARM64_OP_IMM  # noqa: E402

TARGETS = {
    0x1002F2CD8: "cold_register",
    0x1002F2D04: "cold_reg2",
    0x1002F2D34: "after_reg",
    0x1002F348C: "unact_path",
    0x1002F3448: "w20z",
    0x1002F2F68: "version_ne",
    0x1002F2F0C: "pv_notstr",
}


def main() -> int:
    for ins in X.MD.disasm(X.CODE, X.TEXT_VA):
        if ins.mnemonic in ("bl", "b", "b.eq", "b.ne", "cbz", "cbnz",
                            "tbz", "tbnz", "b.hi", "b.lo", "b.cc", "b.cs") and ins.operands:
            op = next((o for o in ins.operands if o.type == ARM64_OP_IMM), None)
            if op is not None and op.imm in TARGETS:
                sa, sn = X.nearest(ins.address)
                print(f"{TARGETS[op.imm]}: {ins.mnemonic} from {sn}+{ins.address - sa:#x} "
                      f"@ {ins.address:#x}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
