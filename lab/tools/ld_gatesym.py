"""Resolve symbols for handle_set_value's gate: fn_0x10002a924 callees
(0x100094648, 0x1000965a0, 0x1000953a8), the global at 0x1000d1ca8,
and callers/writers. Also symbol lookups for nearby helpers.

usage: python ld_gatesym.py
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\lockdownd"
)

m = M.MachO(str(BIN))
data = m.data

addrs = [
    0x100094648, 0x1000965A0, 0x1000953A8,   # fn_0x10002a924 callees
    0x1000941A8, 0x100094118, 0x100094D18,   # ark helpers
    0x10002959C, 0x100028840,               # attr10 check / finegrained check
    0x10001E3F8, 0x100001EC0, 0x10001B668,  # logging
    0x1000D1CA8,                            # global holder
    0x100002D10, 0x100002D24,
]
for a in addrs:
    sym = None
    try:
        sym = m.symbol_at(a)
    except Exception as e:
        sym = f"<err {e}>"
    print(f"  {a:#x}: {sym}")

# dump __stubs/__stub_helper section names + symbol table entries near stubs
print("\nsections:")
for s in m.sections:
    if "stub" in str(s.get("name", "")) or "got" in str(s.get("name", "")).lower() or "const" in str(s.get("name", "")):
        print(f"  {s.get('seg')}/{s.get('name')} addr={s['addr']:#x} size={s['size']:#x} off={s.get('offset')}")

# symbol table: list imports (dyld stubs) - try macho_tool attributes
print("\ngetattr symbols:", [a for a in dir(m) if not a.startswith("_")])
