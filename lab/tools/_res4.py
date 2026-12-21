import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_MEM, ARM64_OP_IMM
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
    if got is None: return None
    fo=va2off(got)
    if fo is None: return None
    raw=struct.unpack_from("<Q", RAW, fo)[0]
    if (raw>>63)&1:
        ordn=raw&0xFFFFFF
        if ordn<len(names): return names[ordn]
    return None
for va in (0x10034ec3c,0x10034ec2c,0x10034ec1c,0x10034ecfc,0x10034ebdc,0x10034ec0c,0x10034ec9c,0x10034edac,0x10034ecdc,0x10034ef1c,0x10034f01c,0x10034f02c,0x10034f0cc,0x10034e75c,0x10034e82c,0x10034e80c,0x10034e89c,0x10034ef9c,0x10034ef0c,0x10034efdc):
    print(f"{va:#x} -> {resolve(va)}")
