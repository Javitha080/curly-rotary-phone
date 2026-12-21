import capstone, struct, sys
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

# decode selector from a stub
SELREF=(0x1003fd930,0x1003fe9f8); METHNAME=(0x1003c3581,0x1003c7605)
def sel_of_stub(stub):
    for i in md.disasm(data[stub-IMAGE_BASE:stub-IMAGE_BASE+64], stub):
        if i.mnemonic=='adrp':
            try: page=int(i.op_str.split('#')[1],16)
            except Exception: page=None
        elif i.mnemonic=='ldr' and 'page' in dir() and page and '[' in i.op_str:
            inner=i.op_str.split('[',1)[1]
            parts=inner.split(',')
            if len(parts)>=2 and '#' in parts[1]:
                try: imm=int(parts[1].split('#')[1].strip().rstrip(']'),16)
                except Exception: continue
                sr=page+imm
                if SELREF[0]<=sr<SELREF[1]:
                    q=struct.unpack_from('<Q',data,sr-IMAGE_BASE)[0]
                    nv=IMAGE_BASE+(q&0xFFFFFFFF)
                    if METHNAME[0]<=nv<METHNAME[1]: return cstr(nv)
    return None

print('=== stub selectors ===')
for s in (0x10034f600, 0x100351ac0, 0x10034f720, 0x10034f600, 0x10034f620, 0x10034f640, 0x10034f660, 0x10034f680, 0x10034f6a0, 0x10034f6c0, 0x10034f6e0):
    print(f'  0x{s:x} -> {sel_of_stub(s)!r}')

# symtab: nearest symbol <= addr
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
import bisect
def sym_at(addr):
    i=bisect.bisect_right(syms,(addr,))-1
    if i<0: return None
    val,so=syms[i]
    e=data.find(b'\x00',stroff+so)
    return val, data[stroff+so:e].decode('utf-8','replace')

print('\n=== function containing each interesting addr ===')
for a in (0x10032ac70, 0x10032c964, 0x10032d034, 0x10032f500, 0x10032c400):
    s=sym_at(a)
    print(f'  0x{a:x}: {s[1]!r} @ 0x{s[0]:x}  (+0x{a-s[0]:x})' if s else f'  0x{a:x}: <no sym>')

# where is 0x10032ac70 / 0x10032c964 relative to function starts?
print('\n=== nearby function starts (syms in 0x10032a000..0x100330000) ===')
for val,so in syms:
    if 0x10032a000<=val<=0x100330000:
        e=data.find(b'\x00',stroff+so)
        print(f'  0x{val:x} {data[stroff+so:e].decode("utf-8","replace")!r}')
