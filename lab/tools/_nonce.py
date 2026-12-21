import capstone, struct, sys
sys.path.insert(0, r'lab\tools')
BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
data = open(BIN,'rb').read()
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
IMAGE_BASE=0x100000000
CF_START,CF_END=0x1003ec528,0x1003f9bc8
CSTR_START,CSTR_END=0x1003b4403,0x1003c3581

def cstr(va, lim=200):
    off=va-IMAGE_BASE
    if not (0<=off<len(data)): return None
    e=data.find(b'\x00',off,off+lim)
    return data[off:e].decode('utf-8','replace') if e>=0 else None

def cfstr(va):
    off=va-IMAGE_BASE
    if off+32>len(data): return None
    q=struct.unpack_from('<Q',data,off+16)[0]
    p=IMAGE_BASE+(q&0xFFFFFFFF)
    return cstr(p) if CSTR_START<=p<CSTR_END else None

start, end = 0x10032d150, 0x10032d340
regs={}
for i in md.disasm(data[start-IMAGE_BASE:end-IMAGE_BASE], start):
    if i.mnemonic=='adrp':
        try: regs[i.op_str.split(',')[0].strip()]=int(i.op_str.split('#')[1],16)
        except Exception: pass
    mark='  >>> ' if i.address==0x10032d308 else '       '
    line=f'{mark}{i.address:08x}  {i.mnemonic:8s} {i.op_str}'
    if i.mnemonic in ('add',):
        ops=[o.strip() for o in i.op_str.split(',')]
        if len(ops)>=3 and ops[1] in regs and '#' in ops[2]:
            try: imm=int(ops[2].lstrip('#'),16)
            except Exception: imm=None
            if imm is not None:
                t=regs[ops[1]]+imm
                s = cfstr(t) if CF_START<=t<CF_END else (cstr(t) if CSTR_START<=t<CSTR_END else None)
                if s: line += f'    ; {s!r}'
    print(line)
