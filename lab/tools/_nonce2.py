import capstone, struct, sys
BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
data = open(BIN,'rb').read()
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
IMAGE_BASE=0x100000000

TARGETS = {0x10032d308: 'nonce-error', 0x10032d1a0: 'Invalid input',
           0x10032d1c8: 'Data Migration not complete',
           0x10032d280: 'already activated',
           0x10032d2c8: 'Failed to allocate dictionary'}

start, end = 0x10032c400, 0x10032d340
print('branches inside the handler region:')
for i in md.disasm(data[start-IMAGE_BASE:end-IMAGE_BASE], start):
    if i.mnemonic.startswith('b') or i.mnemonic in ('cbz','cbnz','tbz','tbnz'):
        t = None
        if '#' in i.op_str:
            try: t = int(i.op_str.split('#')[-1], 16)
            except Exception: pass
        tag = TARGETS.get(t)
        if tag:
            print(f'  {i.address:08x}  {i.mnemonic:6s} {i.op_str:34s} -> {tag}')

# also: what does the handler look like before? find its entry by scanning
# for a nearby 'Invalid input' / first block and print from there
print('\n--- earlier part of handleActivationInfo (0x10032ca00..0x10032cc80) ---')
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
regs={}
for i in md.disasm(data[0x10032ca00-IMAGE_BASE:0x10032cc90-IMAGE_BASE], 0x10032ca00):
    if i.mnemonic=='adrp':
        try: regs[i.op_str.split(',')[0].strip()]=int(i.op_str.split('#')[1],16)
        except Exception: pass
    line=f'       {i.address:08x}  {i.mnemonic:8s} {i.op_str}'
    if i.mnemonic=='add':
        ops=[o.strip() for o in i.op_str.split(',')]
        if len(ops)>=3 and ops[1] in regs and '#' in ops[2]:
            try: imm=int(ops[2].lstrip('#'),16)
            except Exception: imm=None
            if imm is not None:
                t=regs[ops[1]]+imm
                s = cfstr(t) if CF_START<=t<CF_END else (cstr(t) if CSTR_START<=t<CSTR_END else None)
                if s: line += f'    ; {s!r}'
    print(line)
