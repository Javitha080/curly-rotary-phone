import lief
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN
p='lab/pulled/ramdisk/usr/local/bin/restored_external'
b=lief.parse(p); text=[s for s in b.sections if s.name=='__text'][0]
md=Cs(CS_ARCH_ARM64,CS_MODE_LITTLE_ENDIAN); md.detail=True
n=0
for ins in md.disasm(bytes(text.content), text.virtual_address):
    if ins.mnemonic=='adrp':
        print(hex(ins.address), ins.op_str, 'imm=', hex(ins.operands[1].imm), 'reg=', ins.operands[0].reg)
        n+=1
        if n>=15: break
