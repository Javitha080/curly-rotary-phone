import capstone, struct, bisect
BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
data = open(BIN,'rb').read()
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
IMAGE_BASE=0x100000000
CF_START,CF_END=0x1003ec528,0x1003f9bc8
CSTR_START,CSTR_END=0x1003b4403,0x1003c3581
SELREF=(0x1003fd930,0x1003fe9f8); METHNAME=(0x1003c3581,0x1003c7605)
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
def glob_key(gva):
    off=gva-0x100000000
    q=struct.unpack_from('<Q',data,off)[0]
    cfva=0x100000000+(q&0xFFFFFFFF)
    return cfstr(cfva) if CF_START<=cfva<CF_END else f'<0x{cfva:x}>'

off=32; ncmds=struct.unpack_from('<I',data,16)[0]
symoff=nsyms=stroff=None
for _ in range(ncmds):
    cmd,cmdsize=struct.unpack_from('<II',data,off)
    if cmd==0x2: symoff,nsyms,stroff,_=struct.unpack_from('<IIII',data,off+8)
    off+=cmdsize
syms=[]
for k in range(nsyms):
    so,typ,sect,desc,val=struct.unpack_from('<IBBHQ',data,symoff+16*k)
    if val: syms.append((val,so))
syms.sort()
def sym_at(a):
    i=bisect.bisect_right(syms,(a,1<<62))-1
    if i<0: return None
    val,so=syms[i]
    e=data.find(b'\x00',stroff+so)
    return val, data[stroff+so:e].decode('utf-8','replace')

def sel_of_stub(stub):
    page=None
    for i in md.disasm(data[stub-IMAGE_BASE:stub-IMAGE_BASE+64], stub):
        if i.mnemonic=='adrp':
            try: page=int(i.op_str.split('#')[1],16)
            except Exception: page=None
        elif i.mnemonic=='ldr' and page and '[' in i.op_str:
            inner=i.op_str.split('[',1)[1]; parts=inner.split(',')
            if len(parts)>=2 and '#' in parts[1]:
                try: imm=int(parts[1].split('#')[1].strip().rstrip(']'),16)
                except Exception: continue
                sr=page+imm
                if SELREF[0]<=sr<SELREF[1]:
                    q=struct.unpack_from('<Q',data,sr-IMAGE_BASE)[0]
                    nv=IMAGE_BASE+(q&0xFFFFFFFF)
                    if METHNAME[0]<=nv<METHNAME[1]: return cstr(nv)
    return None

def anno(start,end,marks=()):
    regs={}
    for i in md.disasm(data[start-IMAGE_BASE:end-IMAGE_BASE], start):
        if i.mnemonic=='adrp':
            try: regs[i.op_str.split(',')[0].strip()]=int(i.op_str.split('#')[1],16)
            except Exception: pass
        mark='  >>> ' if i.address in marks else '       '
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
        if i.mnemonic=='bl':
            try:
                bt=int(i.op_str.split('#')[1],16)
                s=sel_of_stub(bt)
                if s: t+=f'    ; [{s}]'
                else:
                    sym=sym_at(bt)
                    if sym: t+=f'    ; {sym[1]}'
            except Exception: pass
        print(t)

print('=== _handle_activate call sites of _verify_activation_record ===')
for c in (0x1002fd238, 0x1002fd304, 0x1002fd3ec):
    print(f'\n--- call at 0x{c:x} ---')
    anno(c-72, c+8)

print('\n=== where AccountTokenSignature (0x1003d1a50) is read ===')
n=(len(data)//4)*4
words=struct.unpack_from('<%dI'%(n//4),data,0)
def se(v,b):
    s=1<<(b-1); return (v&(s-1))-(v&s)
def find_adrp(page):
    out=[]
    for i,w in enumerate(words):
        if (w&0x9F000000)!=0x90000000: continue
        immhi=(w>>5)&0x7FFFF; immlo=(w>>29)&0x3
        pc=IMAGE_BASE+i*4
        if (pc&~0xFFF)+(se((immhi<<2)|immlo,21)<<12)==page: out.append(pc)
    return out
def find_add(imm12):
    want=0x91000000|((imm12&0xFFF)<<10)
    return [IMAGE_BASE+i*4 for i,w in enumerate(words) if (w&0xFFFFFC00)==want]
for gva,name in ((0x1003d1a50,'AccountTokenSignature'),(0x1003d1a70,'AccountToken')):
    page,imm=gva&~0xFFF, gva&0xFFF
    adds=set(find_add(imm)); sites=[(a,b) for a in find_adrp(page) for b in adds if 0<b-a<=8]
    print(f'\n{name} (0x{gva:x}): {len(sites)} sites')
    for a,b in sites[:6]:
        print(f'   adrp 0x{a:x} add 0x{b:x}   in {sym_at(b)}')
