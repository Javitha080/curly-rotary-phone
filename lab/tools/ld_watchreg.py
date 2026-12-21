"""Full disassembly of the watch-registration cluster 0x10002c600-0x10002cc80
to learn how lockdownd loads domain/key/notification strings.

Read-only.  usage: python ld_watchreg.py
"""
from __future__ import annotations

import pathlib
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\lockdownd"
)

m = M.MachO(str(BIN))
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.skipdata = True

START, END = 0x10002C5C0, 0x10002CC80
off = m.vm_to_off(START)
blob = m.data[off:off + (END - START)]

# known string VAs in this neighborhood (page 0x1000a4000)
STR = {
    0x1000A4B29: "com.apple.purplebuddy",
    0x1000A4B3F: "com.apple.purplebuddy.backup_state",
    0x1000A4B62: "SetupState",
    0x1000A4B6D: "SetupDone",
    0x1000A4B77: "com.apple.purplebuddy.SetupStateChanged",
    0x1000A4B9F: "SetupFinishedAllSteps",
    0x1000A4BB5: "com.apple.mobile.backup",
    0x1000A4C31: "com.apple.lockdown.datamigrator",
    0x1000A4C51: "MigrationDone",
}

# cfstring wrappers on page 0x1000cf000 (unknown exact VAs except ours)
WRAP = {0x1000CF190: "cf(SetupDone)", 0x1000CF1D0: "cf(SetupFinishedAllSteps)"}


def se(v, b):
    s = 1 << (b - 1)
    return (v & (s - 1)) - (v & s)


def adrp_page(pc, w):
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = se((immhi << 2) | immlo, 21)
    return (pc & ~0xFFF) + (imm << 12)


for ins in md.disasm(blob, START):
    line = f"  {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}"
    # annotate adrp targets
    if ins.mnemonic == "adrp":
        try:
            tgt = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            note = ""
            for va, name in STR.items():
                if va & ~0xFFF == tgt:
                    note = f"   ; page of {name}"
            print(line + note)
            continue
        except Exception:
            pass
    # annotate add imm targeting known strings
    if ins.mnemonic in ("add", "ldr") and "0x" in ins.op_str:
        # resolve against previous adrp: handled by simple heuristic below
        pass
    print(line)
