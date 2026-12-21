"""gate91b -- verify the site-C dispatch arithmetic from raw bytes."""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

va0 = 0x1001AEF00  # not used; real range below
for va in range(0x1001A7EFC, 0x1001A7F88, 4):
    o = m.vm_to_off(va)
    w = struct.unpack_from("<I", data, o)[0]
    ins = next(iter(md.disasm(data[o:o + 4], va)), None)
    print(f"{hex(va)}: {w:08x}  {ins.mnemonic} {ins.op_str}" if ins
          else f"{hex(va)}: {w:08x}  ???")

# candidate K formulas
Q = 0x2D6F7EA8
P = 0xD2908157
K_const = ((Q ^ 0x93B1C555) * 0x1B7287EB) & 0xFFFFFFFF
print("\nK if pointer terms cancel:", hex(K_const))
