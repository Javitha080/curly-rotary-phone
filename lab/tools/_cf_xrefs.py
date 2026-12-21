import lief, struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN
p = 'lab/pulled/ramdisk/usr/local/bin/restored_external'
b = lief.parse(p)
secs = {s.name: s for s in b.sections}
targets = {
    'ShouldHactivate': 0x1002e7ac8,
    'mobileactivationd': 0x1002e7b08,
    'allow-hactivation': 0x1002e7a68,
    'hactivateoff': 0x1002e78a8,
    'disable-hactivation-ma': 0x1002e78c8,
    'DisableHactivation': 0x1002e7e88,
}
# data sections search for pointer low32
for secname in ('__objc_dictobj','__objc_arrayobj','__objc_arraydata','__data','__const','__objc_const'):
    s = secs.get(secname)
    if not s: continue
    d = bytes(s.content)
    for name, va in targets.items():
        low = va & 0xffffffff
        pat = struct.pack('<I', low)
        c = d.count(pat)
        if c:
            print(f'data {secname} contains low32 of {name} x{c} at', [hex(i) for i in [d.find(pat)]])
# text xrefs
text = secs['__text']; tb=bytes(text.content); tva=text.virtual_address
md=Cs(CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN); md.detail=True
pages={}
found=[]
for ins in md.disasm(tb,tva):
    if ins.mnemonic=='adrp':
        try: pages[ins.operands[0].reg]=ins.operands[1].imm
        except: pass
    elif ins.mnemonic in ('add','ldr'):
        try:
            if not ins.operands or ins.operands[0].type!=1: continue
            dst=ins.operands[0].reg
            if ins.operands[1].type==1:
                base=pages.get(ins.operands[1].reg)
                if base is None: continue
                if ins.mnemonic=='add' and len(ins.operands)>=3 and ins.operands[2].type==2:
                    val=base+ins.operands[2].imm
                    for name,tv in targets.items():
                        if val==tv: found.append((ins.address,name,ins))
                elif ins.mnemonic=='ldr' and len(ins.operands)>=3 and ins.operands[2].type==3:
                    val=base+ins.operands[2].mem.disp
                    for name,tv in targets.items():
                        if val==tv: found.append((ins.address,name,ins))
        except Exception: pass
print('text xrefs', len(found))
for a,n,i in found:
    print(hex(a), n, i.mnemonic, i.op_str)
