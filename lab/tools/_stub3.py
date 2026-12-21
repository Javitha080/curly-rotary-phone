import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_MEM, ARM64_OP_IMM, ARM64_OP_REG
BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RAW = open(BIN,"rb").read()
ncmds = struct.unpack_from("<I", RAW, 16)[0]
o=32; segs=[]; cf=None
for _ in range(ncmds):
    cmd,sz = struct.unpack_from("<II", RAW, o)
    if cmd==0x19:
        vm,vs,fo,fs = struct.unpack_from("<QQQQ", RAW, o+24); segs.append((vm,vs,fo,fs))
    if cmd==0x80000034: cf=o
    o+=sz
def va2off(va):
    for vm,vs,fo,fs in segs:
        if vm<=va<vm+fs: return fo+(va-vm)
data_off, data_size = struct.unpack_from("<II", RAW, cf+8)
hdr = RAW[data_off:data_off+data_size]
ver, starts_off, imports_off, symbols_off, imports_count, ifmt, sfmt = struct.unpack_from("<IIIIIII", hdr, 0)
names=[]; p=imports_off
for i in range(imports_count):
    w=struct.unpack_from("<I",hdr,p)[0]; p+=4
    no=w>>9; e=hdr.index(b"\x00", symbols_off+no)
    names.append(hdr[symbols_off+no:e].decode())
md=Cs(CS_ARCH_ARM64,CS_MODE_ARM); md.detail=True
def resolve(va):
    off=va2off(va); regs={}; got=None
    for ins in md.disasm(RAW[off:off+40], va):
        if ins.mnemonic=="adrp": regs[ins.reg_name(ins.operands[0].reg)]=ins.operands[1].imm
        elif ins.mnemonic=="add" and len(ins.operands)==3 and ins.operands[2].type==ARM64_OP_IMM:
            b=regs.get(ins.reg_name(ins.operands[1].reg))
            if b is not None: regs[ins.reg_name(ins.operands[0].reg)]=b+ins.operands[2].imm
        elif ins.mnemonic=="ldr" and ins.operands[1].type==ARM64_OP_MEM:
            b=regs.get(ins.reg_name(ins.operands[1].mem.base))
            if b is not None: got=b+ins.operands[1].mem.disp
        elif ins.mnemonic in ("braa","br","ret"): break
    if got is None: return None,None
    fo=va2off(got)
    if fo is None: return got,None
    return got, struct.unpack_from("<Q", RAW, fo)[0]
for va in (0x10034f16c,0x10034f17c,0x10034f5c0,0x10034f00c,0x10034f04c,0x10034fdc0,0x1003507a0):
    got,raw = resolve(va)
    if raw is None: print(f"stub {va:#x} got={got} (unresolved)"); continue
    bind=(raw>>63)&1
    print(f"stub {va:#x} got={got:#x} raw={raw:#018x} bind={bind}")
    if bind:
        ordn = raw & 0xFFFFFF
        print(f"   ordinal={ordn} -> {names[ordn] if ordn<len(names) else 'OOR'}")
