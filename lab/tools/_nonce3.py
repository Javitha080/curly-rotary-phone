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

start,end = 0x10032cfc0, 0x10032d060
regs={}
for i in md.disasm(data[start-IMAGE_BASE:end-IMAGE_BASE], start):
    if i.mnemonic=='adrp':
        try: regs[i.op_str.split(',')[0].strip()]=int(i.op_str.split('#')[1],16)
        except Exception: pass
    mark='  >>> ' if i.address in (0x10032d044,0x10032d040) else '       '
    line=f'{mark}{i.address:08x}  {i.mnemonic:8s} {i.op_str}'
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

# resolve the call at/before 0x10032d040 -> symbol name if present
print('\n--- symbol containing 0x10032d044 (from Mach-O symtab) ---')
import struct as st
# parse LC_SYMTAB
off=32; ncmds=st.unpack_from('<I',data,16)[0]
symoff=nsyms=stroff=strsize=None
for _ in range(ncmds):
    cmd,cmdsize=st.unpack_from('<II',data,off)
    if cmd==0x2:
        symoff,nsyms,stroff,strsize=st.unpack_from('<IIII',data,off+8)
    off+=cmdsize
print('symtab nsyms=',nsyms,'stroff=',hex(stroff) if stroff else None)
if symoff:
    best=None
    for k in range(nsyms):
        so,typ,sect,desc,val=st.unpack_from('<IBBHQ',data,symoff+16*k)
        if val and val<=0x10032d044 and (best is None or val>best[0]):
            best=(val,so,typ)
    if best:
        val,so,_=best
        e=data.find(b'\x00',stroff+so)
        name=data[stroff+so:e].decode('utf-8','replace')
        print(f'  nearest sym <= addr: 0x{val:x}  {name!r}  (delta +0x{0x10032d044-val:x})')
