import sys
sys.path.insert(0, r'lab/tools')
import fixups as F
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

raw = F.RAW
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = False

def dis(va, n=40, back=0):
    o = F.va2off(va) - back
    base = va - back
    for ins in md.disasm(raw[o:o + n * 4], base):
        print('%x: %s %s' % (ins.address, ins.mnemonic, ins.op_str))

for a in [0x1002a76d0, 0x1002a85b0, 0x10020b8dc, 0x100266218, 0x1002aefa4]:
    print('===== %x' % a)
    dis(a, 18)
