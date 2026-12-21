import capstone, struct, sys, re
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

# 1. all cstrings containing 'Nonce' (case-insensitive)
print('=== cstrings containing "nonce" ===')
pos=0
b=data
seen=set()
for m in re.finditer(rb'[Nn]once', data):
    s=m.start()
    # find start of string
    st=s
    while st>0 and data[st-1] >= 0x20 and data[st-1] < 0x7f: st-=1
    en=data.find(b'\x00', s)
    txt=data[st:en].decode('utf-8','replace')
    if txt not in seen:
        seen.add(txt)
        print(f'  0x{IMAGE_BASE+st:x}: {txt!r}')

# 2. concise callers
n=(len(data)//4)*4
words=struct.unpack_from('<%dI'%(n//4),data,0)
def se(v,b):
    s=1<<(b-1); return (v&(s-1))-(v&s)
def bl_targets():
    out={}
    for i,w in enumerate(words):
        if (w&0xFC000000)!=0x94000000: continue
        pc=IMAGE_BASE+i*4
        t=pc+se(w&0x3FFFFFF,26)*4
        out.setdefault(t,[]).append(pc)
    return out
calls=bl_targets()

def anno(site, before=36, after=16):
    s=site-before
    lines=[]; regs={}
    for i in md.disasm(data[s-IMAGE_BASE:s-IMAGE_BASE+before+after], s):
        if i.mnemonic=='adrp':
            try: regs[i.op_str.split(',')[0].strip()]=int(i.op_str.split('#')[1],16)
            except Exception: pass
        mark='  >>> ' if i.address==site else '       '
        t=f'{mark}{i.address:08x}  {i.mnemonic:8s} {i.op_str}'
        if i.mnemonic=='add':
            ops=[o.strip() for o in i.op_str.split(',')]
            if len(ops)>=3 and ops[1] in regs and '#' in ops[2]:
                try: imm=int(ops[2].lstrip('#'),16)
                except Exception: imm=None
                if imm is not None:
                    tgt=regs[ops[1]]+imm
                    s2=cfstr(tgt) if CF_START<=tgt<CF_END else (cstr(tgt) if CSTR_START<=tgt<CSTR_END else None)
                    if s2: t+=f'    ; {s2!r}'
        lines.append(t)
    return '\n'.join(lines)

for stub,desc in ((0x100351aa0,'setActivationNonce:'),(0x10034f700,'activationNonce (get)')):
    sites=calls.get(stub,[])
    print(f'\n=== callers of {desc} (0x{stub:x}): {len(sites)} ===')
    for s in sites:
        print(f'\n  at 0x{s:x}')
        print('   '+anno(s).replace('\n','\n   '))
