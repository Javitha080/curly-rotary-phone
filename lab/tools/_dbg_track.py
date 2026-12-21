"""Debug the register tracker on specific call sites."""
import pathlib
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\lockdownd"
)
m = M.MachO(str(BIN))
data = m.data
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.skipdata = True

pc = 0x1000116DC
start = pc - 0x40
off = m.vm_to_off(start)
blob = data[off:off + (pc - start) + 4]
for ins in md.disasm(blob, start):
    mark = "  <<<" if ins.address == pc else ""
    print(f"{ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}{mark}")
