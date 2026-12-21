import capstone, sys
sys.path.insert(0, r'lab\tools')
BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
data = open(BIN,'rb').read()
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True

def cstr(va, lim=120):
    off = va - 0x100000000
    if off < 0 or off >= len(data): return None
    e = data.find(b'\x00', off, off+lim)
    return data[off:e].decode('utf-8','replace') if e>=0 else None

# cfstring object -> its characters string
def cf(va):
    off = va - 0x100000000
    if off+32 > len(data): return None
    import struct
    q16 = struct.unpack_from('<Q', data, off+16)[0]
    return cstr(0x100000000 + (q16 & 0xFFFFFFFF))

def refs(start_va, before=60, after=40):
    s = start_va - before
    out=[]
    for i in md.disasm(data[s-0x100000000 : s-0x100000000+before+after], s):
        out.append(i)
    return out

def annotate(insn):
    t = insn.op_str
    # adrp+add pair resolution done separately
    return f'{insn.mnemonic:8s} {t}'

for site in (0x1002e5a8c, 0x1002e606c, 0x1002e62d8, 0x1002ed858):
    print(f'\n{"="*78}\n=== "Request missing required key" site 0x{site:x} ===')
    ins = refs(site, 72, 44)
    # resolve adrp+add to cfstrings in this window
    regs = {}
    for k, insn in enumerate(ins):
        if insn.mnemonic == 'adrp':
            try: regs[insn.op_str.split(',')[0].strip()] = int(insn.op_str.split('#')[1],16)
            except Exception: pass
        mark = '   >>> ' if insn.address == site else '       '
        line = f'{mark}{insn.address:08x}  {insn.mnemonic:8s} {insn.op_str}'
        # if this is an add producing a cfstring, annotate
        if insn.mnemonic == 'add':
            ops = [o.strip() for o in insn.op_str.split(',')]
            if len(ops)>=3 and ops[1] in regs and '#' in ops[2]:
                try: imm = int(ops[2].lstrip('#'),16)
                except Exception: imm = None
                if imm is not None:
                    tgt = regs[ops[1]] + imm
                    s = cf(tgt)
                    if s: line += f'    ; -> __cfstring 0x{tgt:x} = {s!r}'
        print(line)
