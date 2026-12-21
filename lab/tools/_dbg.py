import capstone, struct
BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
data = open(BIN,'rb').read()
print('file size', hex(len(data)))
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True

WANT = 0x1003b8b8f   # Hactivation is enabled...

# 1. is there a __cfstring pointing at WANT?
found_cf = None
for off in range(0, len(data)-16, 8):
    p = struct.unpack_from('<Q', data, off+8)[0]
    if p == WANT:
        found_cf = 0x100000000 + off
        break
print('cfstring holding WANT:', hex(found_cf) if found_cf else None)

# 2. walk code, track adrp
n_adrp = 0
hits = []
regs = {}
for insn in md.disasm(data[0:0x400000], 0x100000000):
    if insn.mnemonic == 'adrp':
        n_adrp += 1
        try:
            page = int(insn.op_str.split('#')[1], 16)
        except Exception:
            continue
        regs[insn.op_str.split(',')[0].strip()] = page
        continue
    if insn.mnemonic in ('add','ldr'):
        if '[' in insn.op_str:
            inner = insn.op_str.split('[',1)[1]
            br = inner.split(',')[0].strip().rstrip(']')
            imm = 0
            if ',' in inner:
                h = inner.split(',',1)[1].strip().rstrip(']')
                if h.startswith('#'):
                    try: imm = int(h[1:], 16) if h.startswith('#0x') else int(h[1:])
                    except Exception: imm = 0
            if br in regs:
                t = regs[br] + imm
                if t == WANT or (found_cf and t == found_cf):
                    hits.append((insn.address, insn.mnemonic, insn.op_str, hex(t)))
        else:
            ops = [o.strip() for o in insn.op_str.split(',')]
            if len(ops) >= 3 and ops[1] in regs and '#' in ops[2]:
                try: imm = int(ops[2].strip().lstrip('#'), 16)
                except Exception: imm = 0
                t = regs[ops[1]] + imm
                if t == WANT or (found_cf and t == found_cf):
                    hits.append((insn.address, insn.mnemonic, insn.op_str, hex(t)))
print('adrp seen:', n_adrp, ' distinct regs:', len(regs))
print('hits:', len(hits))
for h in hits[:20]: print('  ', h)
