"""Read method-name / cstring at addresses resolved from selrefs near
the gate's objc stub (0x1000965a0) and the global holder 0x1000d1ca8.

usage: python ld_selstr.py
"""
from __future__ import annotations

import pathlib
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
    0x1000b566d, 0x1000b5681, 0x1000b568a, 0x1000b5699, 0x1000b56aa,
    0x1000b56b5, 0x1000b56d2, 0x1000b56e1, 0x1000b56ed, 0x1000b56fa,
    0x1000b4f94, 0x1000b4e6e,
]

for va in addrs:
    sec = None
    try:
        sec = m.section_of(va)
    except Exception as e:
        print(f"  {va:#x}: <section_of err {e}>")
        continue
    name = sec.get("name") if isinstance(sec, dict) else str(sec)
    # read cstring from file at this VA regardless of section
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        s = data[off:end].decode("utf-8", "replace")
    except Exception as e:
        s = f"<read err {e}>"
    print(f"  {va:#x} [{name}]: {s!r}")

# disasm helper: dump the gate stub's instruction bytes for manual decode
print("\n=== stub 0x1000965a0 raw ===")
try:
    off = m.vm_to_off(0x1000965A0)
    import capstone  # noqa
    md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
    md.detail = False
    for insn in md.disasm(data[off:off + 0x40], 0x1000965A0):
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}")
        if insn.mnemonic in ("br", "b", "ret", "retab"):
            break
except Exception as e:
    print("  err", e)
