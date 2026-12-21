"""Print annotated-disassembly lines whose address falls in [start, end)."""
from __future__ import annotations

import re
import sys
import pathlib

LINE = re.compile(r"^(0x[0-9a-fA-F]+):")


def main() -> int:
    if len(sys.argv) != 4:
        print("usage: asm_range.py <file.asm> <start_hex> <end_hex>")
        return 2
    path = pathlib.Path(sys.argv[1])
    start = int(sys.argv[2], 16)
    end = int(sys.argv[3], 16)
    for raw in path.read_text(encoding="utf-8", errors="replace").splitlines():
        m = LINE.match(raw)
        if not m:
            continue
        addr = int(m.group(1), 16)
        if start <= addr < end:
            print(raw)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
