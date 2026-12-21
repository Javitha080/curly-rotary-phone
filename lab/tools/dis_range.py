"""Disassemble a VA range of the 24B156 mobileactivationd (no deps beyond capstone)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import macho_tool as M

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN = r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\ipsw-24B156\mobileactivationd"
start = int(sys.argv[1], 0)
end = int(sys.argv[2], 0)

m = M.MachO(BIN)
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = False
code = m.read(start, end - start)
for insn in md.disasm(code, start):
    print(f"0x{insn.address:08x}:  {insn.mnemonic:8s} {insn.op_str}")
