import struct, re
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_MEM
BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RAW = open(BIN,"rb").read()
ncmds = struct.unpack_from("<I", RAW, 16)[0]
o=32; segs=[]; cf=None
for _ in range(ncmds):
    cmd,sz = struct.unpack_from("<II", RAW, o)
    if cmd==0x19:
        vm,vs,fo,fs = struct.unpack_from("<QQQQ", RAW, o+24)
        segs.append((vm,vs,fo,fs))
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
seg_count,=struct.unpack_from("<I", hdr, starts_off)
sio=struct.unpack_from(f"<{seg_count}I", hdr, starts_off+4)
info=[]
for i,s in enumerate(sio):
    if not s: info.append(None); continue
    b=starts_off+s
    size,page_size,ptf = struct.unpack_from("<IHH", hdr, b)
    seg_offset, = struct.unpack_from("<Q", hdr, b+8)
    maxvp,page_count = struct.unpack_from("<IH", hdr, b+16)
    info.append((b,page_size,ptf,page_count))
    print(f"seg{i} size={size} page_size={page_size} ptr_fmt={ptf} pages={page_count} seg_off={seg_offset:#x}")
md=Cs(CS_ARCH_ARM64,CS_MODE_ARM); md.detail=True
for va in (0x10034f16c,0x10034f17c,0x10034f5c0,0x10034f00c,0x10034f04c):
    off=va2off(va); regs={}; got=None
    for ins in md.disasm(RAW[off:off+32], va):
        if ins.mnemonic=="adrp": regs[ins.reg_name(ins.operands[0].reg)]=ins.operands[1].imm
        elif ins.mnemonic=="ldr" and ins.operands[1].type==ARM64_OP_MEM:
            b=regs.get(ins.reg_name(ins.operands[1].mem.base))
            if b is not None: got=b+ins.operands[1].mem.disp
        elif ins.mnemonic in ("braa","br","ret"): break
    print(f"\nstub {va:#x} got={got and hex(got)}")
    if got is None: continue
    fo=va2off(got)
    if fo is None: print("  got not in file"); continue
    raw=struct.unpack_from("<Q", RAW, fo)[0]
    print(f"  raw={raw:#018x} bit63={(raw>>63)&1} bit62={(raw>>62)&1}")
    for shift in (0,9,16,24,32):
        v=(raw>>shift)&0x7FFFFF
        if v<len(names): print(f"   shift{shift}: ord={v} -> {names[v]}")
