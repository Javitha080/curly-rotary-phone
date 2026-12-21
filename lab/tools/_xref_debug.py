import lief, struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN
p = 'lab/pulled/ramdisk/usr/local/bin/restored_external'
b = lief.parse(p)
secs = list(b.sections)
for s in secs:
    if s.offset <= 0x20fc5a < s.offset + s.size:
        print('contains 20fc5a:', s.name, hex(s.virtual_address), hex(s.offset), hex(s.size))
    if s.offset <= 0x2ffb38 < s.offset + s.size:
        print('contains 2ffb38:', s.name, hex(s.virtual_address), hex(s.offset), hex(s.size))
print('all sections:')
for s in secs:
    print(f'{s.name:24} va={s.virtual_address:#x} off={s.offset:#x} size={s.size:#x}')

text = [s for s in secs if s.name == '__text'][0]
tb = bytes(text.content); tva = text.virtual_address
md = Cs(CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN)
md.detail = True
print('ADRP pages in 0x10020e000-0x100210000:')
count = 0
for ins in md.disasm(tb, tva):
    if ins.mnemonic == 'adrp':
        try:
            imm = ins.operands[1].imm
        except Exception:
            continue
        if 0x10020e000 <= imm <= 0x100210000:
            count += 1
            print(hex(ins.address), ins.op_str)
            if count > 30: break
print('count', count)
