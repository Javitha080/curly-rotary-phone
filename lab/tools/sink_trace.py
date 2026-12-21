"""Resolve the logging sink used by a given cstring.

Locates the string, finds code refs (adrp+add), then disassembles a
window after each ref to identify the callee (os_log / syslog / MALog).
"""
from __future__ import annotations

import sys

sys.path.insert(0, "lab/tools")
import ma_xref as X  # noqa: E402


def str_va(text: str) -> int | None:
    idx = X.RAW.find(text.encode())
    if idx < 0:
        return None
    for vm, off, sz in X.SEGS:
        if off <= idx < off + sz:
            return vm + (idx - off)
    return None


def show_around(va: int, before: int = 0x40, after: int = 0x60) -> None:
    start = va - before
    for ins in X.MD.disasm(X.CODE[start - X.TEXT_VA : start - X.TEXT_VA + before + after], start):
        mark = "  <== " if ins.address == va else ""
        sn, sa = X.nearest(ins.address)
        print(f"    {ins.address:#011x}: {ins.mnemonic:8s} {ins.op_str}{mark}")
        if ins.mnemonic == "bl":
            tgt = ins.operands[0].imm if ins.operands else 0
            tname = X.nearest(tgt)[1]
            if tname:
                print(f"                     -> {tname} @ {tgt:#x}")


def main() -> int:
    needles = sys.argv[1:] or [
        "Hactivation is enabled, short circuiting activation state to Activated.",
        "Failed to activate device.",
    ]
    for t in needles:
        va = str_va(t)
        print(f"\n{'='*78}\nSTRING {t[:70]!r}\n  va={va and hex(va)}")
        if va is None:
            print("  NOT FOUND")
            continue
        refs = X.str_refs(va)
        print(f"  refs={len(refs)}")
        for r in refs[:5]:
            sn, sa = X.nearest(r)
            print(f"\n  ref {r:#x}  in {sn}+{r-sa:#x}")
            show_around(r)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
