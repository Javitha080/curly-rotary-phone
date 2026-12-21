import capstone, struct, json, glob, re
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
    if not (CF_START<=va<CF_END): return None
    off=va-IMAGE_BASE
    q=struct.unpack_from('<Q',data,off+16)[0]
    p=IMAGE_BASE+(q&0xFFFFFFFF)
    return cstr(p) if CSTR_START<=p<CSTR_END else None

print('=== createActivationInfoWithCompletionBlock: 0x10032c7d0 .. 0x10032c980 ===')
regs={}
for i in md.disasm(data[0x10032c7d0-IMAGE_BASE:0x10032c980-IMAGE_BASE], 0x10032c7d0):
    if i.mnemonic=='adrp':
        try: regs[i.op_str.split(',')[0].strip()]=int(i.op_str.split('#')[1],16)
        except Exception: pass
    mark='  >>> ' if i.address in (0x10032c944,0x10032c964,0x10032c970) else '       '
    t=f'{mark}{i.address:08x}  {i.mnemonic:8s} {i.op_str}'
    if i.mnemonic in ('add',):
        ops=[o.strip() for o in i.op_str.split(',')]
        if len(ops)>=3 and ops[1] in regs and '#' in ops[2]:
            try: imm=int(ops[2].lstrip('#'),16)
            except Exception: imm=None
            if imm is not None:
                tgt=regs[ops[1]]+imm
                s2=cfstr(tgt) if CF_START<=tgt<CF_END else (cstr(tgt) if CSTR_START<=tgt<CSTR_END else None)
                if s2: t+=f'    ; {s2!r}'
    print(t)

print('\n=== round-1 live response for CreateActivationInfoRequest ===')
for p in sorted(glob.glob(r'lab\snapshots\fuzz-ma-*.json')):
    if 'ma2' in p: continue
    res=json.load(open(p,encoding='utf-8'))
    for r in res.get('rounds',[]):
        if 'CreateActivationInfo' in str(r.get('cmd','')):
            print(f'  {p}: {r.get("cmd")} / {r.get("label")} -> {str(r.get("resp"))[:600]}')
