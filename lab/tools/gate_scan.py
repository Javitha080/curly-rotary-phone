import sys
sys.path.insert(0, r'lab/tools')
import fixups as F
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

raw = F.RAW
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.skipdata = True
text_va = 0x100000000
text_size = 0x3d0000
off = F.va2off(text_va)
code = raw[off:off + text_size]

adrp = {}
hits = []
for ins in md.disasm(code, text_va):
    m = ins.mnemonic
    ops = ins.op_str
    if m == 'adrp':
        # adrp x8, #0x1003e3000
        try:
            reg, imm = ops.split(', ')
            adrp[reg] = int(imm.replace('#', ''), 16)
        except Exception:
            pass
        continue
    if m == 'add' and ', #0xfb0' in ops:
        parts = ops.split(', ')
        if len(parts) == 3 and parts[0] == parts[1] and parts[0] in adrp:
            if adrp[parts[0]] == 0x1003e3000:
                hits.append((ins.address, parts[0]))
                adrp.pop(parts[0], None)
        continue
    if m.startswith('ldr') and hits and ins.address - hits[-1][0] < 40:
        # ldr xN, [xM, #imm]
        try:
            dst, mem = ops.split(', [')
            base, imm = mem.split(', #')
            if base == hits[-1][1]:
                hits[-1] = (hits[-1][0], hits[-1][1], dst, int(imm.rstrip(']'), 0))
        except Exception:
            pass

print('gate uses:', len(hits))
for h in hits:
    print('%x reg=%s ldr %s' % (h[0], h[1], h[2:] if len(h) > 2 else ''))
