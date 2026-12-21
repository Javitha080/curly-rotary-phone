#!/usr/bin/env python3
"""Resolve data slots (CFString / object refs) in mobileactivationd 24B156."""
from __future__ import annotations

import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
import fixups as F  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)


def main(argv):
    m = M.MachO(str(BIN))
    for a in argv[1:]:
        va = int(a, 16)
        info = F.slot(va)
        if not info:
            print(f"{va:#x}: no fixup (raw content {m.read(va, 8).hex()})")
            continue
        print(f"{va:#x}: slot={info!r}")
        kind = info[0]
        tgt = info[1]
        if isinstance(tgt, int) and kind in ("rebase", "auth"):
            s = F.cfstring_at(tgt)
            if s is not None:
                print(f"    CFSTR={s!r}")
            else:
                b = m.read(tgt, 16)
                print(f"    data={b.hex() if b else '?'}")


if __name__ == "__main__":
    main(sys.argv)
