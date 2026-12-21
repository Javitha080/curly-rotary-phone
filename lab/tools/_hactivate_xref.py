import lief, struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN

p = 'lab/pulled/ramdisk/usr/local/bin/restored_external'
b = lief.parse(p)
secs = {s.name: s for s in b.sections}
text = secs['__text']
text_bytes = bytes(text.content)
text_va = text.virtual_address
print('text', hex(text_va), hex(len(text_bytes)))

targets = {
    'ShouldHactivate': 0x10020fc5a,
    'DisableHactivation': 0x100210032,
    'allow-hactivation': 0x10020fc23,
    'hactivateoff': 0x10020fb44,
    'disable-hactivation-ma': 0x10020fb6a,
    'mg_shouldHactivate': 0x1002ffb38,
}
# raw pointer search
raw = open(p,'rb').read()
for name, va in targets.items():
    pat = struct.pack('<Q', va)
    idxs = []
    start = 0
    while True:
        i = raw.find(pat, start)
        if i < 0: break
        idxs.append(i)
        start = i+1
    print(f'{name}: va={va:#x} raw pointer occurrences={len(idxs)} at {[hex(x) for x in idxs[:8]]}')

print('=== disasm xrefs ===')
md = Cs(CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN)
md.detail = True
# map adrp register -> page
pages = {}
found = []
for ins in md.disasm(text_bytes, text_va):
    m = ins.mnemonic
    if m == 'adrp':
        try:
            reg = ins.operands[0].reg
            imm = ins.operands[1].imm
            pages[reg] = imm
        except Exception:
            pass
    elif m in ('add','ldr') and ins.operands and ins.operands[0].type == 1:
        try:
            dst = ins.operands[0].reg
            if ins.operands[1].type == 1:  # reg
                src = ins.operands[1].reg
                base = pages.get(src)
                if base is not None:
                    if m == 'add' and len(ins.operands) >= 3 and ins.operands[2].type == 2:
                        val = base + ins.operands[2].imm
                        for name, tva in targets.items():
                            if val == tva:
                                found.append((ins.address, name, ins))
                    elif m == 'ldr' and len(ins.operands) >= 3 and ins.operands[2].type == 3:
                        val = base + ins.operands[2].mem.disp
                        for name, tva in targets.items():
                            if val == tva:
                                found.append((ins.address, name, ins))
        except Exception:
            pass
print('xrefs', len(found))
for addr, name, ins in found:
    print(hex(addr), name, ins.mnemonic, ins.op_str)
