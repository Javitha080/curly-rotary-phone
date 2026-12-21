import pathlib,struct
from capstone import *
BIN=r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RAW=pathlib.Path(BIN).read_bytes()
md=Cs(CS_ARCH_ARM64,CS_MODE_ARM)
o=0x34ec3c
for ins in md.disasm(RAW[o:o+24],0x10034ec3c):
    print(hex(ins.address),ins.mnemonic,ins.op_str)
