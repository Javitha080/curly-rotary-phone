import pathlib,struct
BIN=r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RAW=pathlib.Path(BIN).read_bytes()
ncmds=struct.unpack_from("<I",RAW,16)[0];off=32;SEGS=[];fx=None
for _ in range(ncmds):
    c,s=struct.unpack_from("<II",RAW,off)
    if c==0x19:
        nm=RAW[off+8:off+24].split(b"\x00")[0].decode();vm,vs,fo,fs=struct.unpack_from("<QQQQ",RAW,off+24);SEGS.append((nm,vm,vs,fo,fs))
    elif c==0x80000034:
        fx=struct.unpack_from("<II",RAW,off+8)
    off+=s
def va2off(va):
    for _n,vm,vs,fo,fs in SEGS:
        if vm<=va<vm+vs and va-vm<fs: return fo+(va-vm)
print("SEGS",[(n,hex(vm),hex(vs),hex(fo),hex(fs)) for n,vm,vs,fo,fs in SEGS])
d,ds=fx
fxb=RAW[d:d+ds]
hdr=struct.unpack_from("<IIIIIII",fxb,0)
print("fixups hdr",hdr)
ver,starts,imp_off,sym_off,imp_count,imp_fmt,sym_fmt=hdr
print("imports_count",imp_count,"fmt",imp_fmt)
seg_count=struct.unpack_from("<I",fxb,starts)[0]
print("seg_count",seg_count)
info=struct.unpack_from(f"<{seg_count}I",fxb,starts+4)
print("info",[hex(x) for x in info])
va=0x1003fad38
o=va2off(va)
print("slot off",hex(o),"val",hex(struct.unpack_from("<Q",RAW,o)[0]))
segidx=[n for n,(nm,vm,vs,fo,fs) in enumerate(SEGS) if vm<=va<vm+vs][0]
print("segidx",segidx,SEGS[segidx][0])
p=starts+info[segidx]
size,page_size,pfmt,segoff,mv,pc=struct.unpack_from("<IHHQIH",fxb,p)
print("chainhdr size",size,"page_size",page_size,"fmt",pfmt,"segoff",hex(segoff),"pc",pc)
pgs=struct.unpack_from(f"<{pc}H",fxb,p+22)
print("page_start",[hex(x) for x in pgs])
page_idx=(va-SEGS[segidx][1])//page_size
print("page_idx",page_idx,"ps",hex(pgs[page_idx]))
for mult in (1,4):
    cva=SEGS[segidx][1]+page_idx*page_size+(pgs[page_idx]&0x7fff)*mult
    print("mult",mult,"cva",hex(cva),"off",hex(va2off(cva) or 0),"val",hex(struct.unpack_from("<Q",RAW,va2off(cva))[0]))
syms=fxb[sym_off:]
for i in range(min(imp_count,8)):
    raw=struct.unpack_from("<I",fxb,imp_off+i*4)[0]
    no=(raw>>9)&0x7ffff
    e=syms.find(b"\x00",no)
    print(i,hex(raw),syms[no:e])
