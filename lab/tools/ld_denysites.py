"""Enumerate EVERY SetProhibited deny site (fixup-aware).
Slot = 0x1000bdce0 holds 0x00080000000cfc80 -> dec() == struct 0x1000cfc80.
Find every adrp+add code ref to the slot, then disasm 14 insns before each to
identify the enclosing decision."""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
SLOT = 0x1000BDCE0
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def stub(va):
    try:
        n = m.stub_name(va)
        if n: return n
    except Exception: pass
    return None

refs = []
for off in range(0, min(0xC0000, len(data) - 3), 4):
    w = struct.unpack_from("<I", data, off)[0]
    if (w & 0xFFC00000) == 0x91000000:
        rn = (w >> 5) & 0x1F
        imm12 = (w >> 10) & 0xFFF
        if (w >> 22) & 1: continue
        for b in range(1, 9):
            ob = off - 4 * b
            if ob < 0: break
            wb = struct.unpack_from("<I", data, ob)[0]
            if (wb & 0x9F000000) == 0x90000000 and (wb & 0x1F) == rn:
                immlo = (wb >> 29) & 3
                immhi = (wb >> 5) & 0x7FFFF
                imm = (immhi << 2) | immlo
                if imm & (1 << 20): imm -= 1 << 21
                if ((TEXT + ob) & ~0xFFF) + (imm << 12) + imm12 == SLOT:
                    refs.append(TEXT + off)
                break
refs = sorted(set(refs))
print(f"SetProhibited slot {SLOT:#x} refs: {[hex(r) for r in refs]}")

for r in refs:
    print(f"\n=== deny site ref {r:#x} : 18 insns before ===")
    va = r - 72
    off0 = m.vm_to_off(va)
    for insn in md.disasm(data[off0:off0 + 92], va):
        ann = ""
        if insn.mnemonic == "bl":
            try:
                nm = stub(int(insn.op_str.lstrip("#"), 16))
                if nm: ann = f"  ; {nm}"
            except Exception: pass
        mark = " <<<< REF" if insn.address == r else ""
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}{mark}")
        if insn.address >= r: break
