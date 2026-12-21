"""gate36 - every cfstring referenced by the mobileactivationd dispatcher.

Disassemble 0x1002e55c0..0x1002e6540 and resolve each adrp/add slot through
the chained fixups to its cfstring.  Prints unique strings in first-use order
so the recognized command list can be compared with the live 28-command sweep.
"""
from __future__ import annotations

import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import fixups  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True

START, END = 0x1002E55C0, 0x1002E6540


def slot_name(va):
    try:
        kind, payload = fixups.slot(va)[:2]
    except Exception:
        return None
    if kind in ("rebase", "auth-rebase"):
        return fixups.cfstring_at(payload)
    return None


o = m.vm_to_off(START)
regs = {}
seen = []
for ins in md.disasm(data[o:o + (END - START)], START):
    p = [x.strip() for x in ins.op_str.split(",")]
    if ins.mnemonic == "adrp":
        try:
            regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
        except Exception:
            regs[p[0]] = None
    elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and p[2].startswith("#"):
        base = regs.get(p[1])
        if isinstance(base, int):
            try:
                va = base + int(p[2][1:], 16)
            except Exception:
                continue
            name = slot_name(va)
            if name and name not in seen:
                seen.append(name)
                print(f"{ins.address:#x}  {va:#x}  {name}")
    elif ins.mnemonic in ("ldr", "ldur") and "[" in ins.op_str:
        try:
            rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
            inner = rest[1:-1] if rest.startswith("[") else ""
            if ", #" in inner:
                b, i2 = inner.split(", #")
                imm = int(i2, 16) if i2.startswith("0x") else int(i2)
            else:
                b, imm = inner.strip().rstrip("]"), 0
            bv = regs.get(b.strip())
            if isinstance(bv, int):
                name = slot_name(bv + imm)
                if name and name not in seen:
                    seen.append(name)
                    print(f"{ins.address:#x}  ldr {bv + imm:#x}  {name}")
        except Exception:
            pass

print(f"\n[*] unique cfstrings: {len(seen)}")
