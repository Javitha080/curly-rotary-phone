"""gate35 - re-read the "data tables" at 0x100420380 / 0x100437dd0.

gate30 treated qwords there as a dispatch table because they contain
0x1002fce30.  Both addresses are inside LC_SYMTAB in __LINKEDIT, not in
__DATA_CONST.  Decode the real nlist_64 entries and resolve their names.
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))

symtab = None
off = 0x20
for _ in range(64):
    cmd, size = struct.unpack_from("<II", m.data, off)
    if cmd == 0:
        break
    if cmd == 0x2:
        symtab = struct.unpack_from("<IIII", m.data, off + 8)
        break
    off += size
assert symtab, "no LC_SYMTAB"
symoff, nsyms, stroff, strsize = symtab
strtab = m.data[stroff:stroff + strsize]
print(f"[*] LC_SYMTAB symoff={symoff:#x} nsyms={nsyms} stroff={stroff:#x} strsize={strsize}")
print(f"[*] symtab file range {symoff:#x}..{symoff + nsyms * 16:#x}; "
      f"strtab range {stroff:#x}..{stroff + strsize:#x}")

syms = []
for i in range(nsyms):
    strx, ntype, nsect, ndesc, nval = struct.unpack_from("<IBBHQ", m.data, symoff + i * 16)
    end = strtab.find(b"\0", strx)
    name = strtab[strx:end].decode("utf-8", "replace") if 0 <= strx < len(strtab) else "?"
    syms.append((i, strx, ntype, nsect, ndesc, nval, name))

print("\n=== (1) section check ===")
for va in (0x100420380, 0x100420390, 0x1004203B0, 0x100437DD0):
    print(f"  {va:#x}  {m.section_of(va) or '<__LINKEDIT / no section>'}")

print("\n=== (2) real nlist64 entries around the gate30 reads ===")
for i, strx, ntype, nsect, ndesc, nval, name in syms:
    fo = symoff + i * 16
    if 0x420340 <= fo <= 0x4203D0 or 0x437D80 <= fo <= 0x437E40:
        print(f"  [{i}] file={fo:#x} strx={strx:#x} type={ntype:#x} sect={nsect} "
              f"desc={ndesc:#x} value={nval:#x}  {name}")

print("\n=== (3) names for the strx values inside the alternating qwords ===")
for sx in (0x4950, 0x4961, 0x4972, 0x4985, 0x4994, 0x49A4):
    end = strtab.find(b"\0", sx)
    print(f"  strx={sx:#x} -> {strtab[sx:end].decode('utf-8', 'replace')!r}")

print("\n=== (4) every symbol whose value is 0x1002fce30 ===")
for i, strx, ntype, nsect, ndesc, nval, name in syms:
    if nval == 0x1002FCE30:
        print(f"  [{i}] file={symoff + i * 16:#x} strx={strx:#x} type={ntype:#x} "
              f"sect={nsect} desc={ndesc:#x}  {name!r}")
