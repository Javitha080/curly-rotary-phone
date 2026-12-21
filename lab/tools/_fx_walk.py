import pathlib,struct
BIN=r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RAW=pathlib.Path(BIN).read_bytes()
ncmds=struct.unpack_from("<I",RAW,16)[0];off=32;SEGS=[];fx=None
for _ in range(ncmds):
    c,s=struct.unpack_from("<II",RAW,off)
    if c==0x19:
        nm=RAW[off+8:off+24].split(b"\x00")[0].decode();vm,vs,fo,fs=struct.unpack_from("<QQQQ",RAW,off+24);SEGS.append((nm,vm,vs,fo,fs))
    elif c==0x80000034: fx=struct.unpack_from("<II",RAW,off+8)
    off+=s
def va2off(va):
    for _n,vm,vs,fo,fs in SEGS:
        if vm<=va<vm+vs and va-vm<fs: return fo+(va-vm)
d,ds=fx; f=RAW[d:d+ds]
ver,starts,imp_off,sym_off,imp_count,imp_fmt,sym_fmt=struct.unpack_from("<IIIIIII",f,0)
seg_count=struct.unpack_from("<I",f,starts)[0]
info=struct.unpack_from(f"<{seg_count}I",f,starts+4)
si=2
p=starts+info[si]
size,page_size,pfmt,segoff,mv,pc=struct.unpack_from("<IHHQIH",f,p)
pgs=struct.unpack_from(f"<{pc}H",f,p+22)
vm=SEGS[si][1]
print("page_size",page_size,"fmt",pfmt,"pc",pc,"pgs",[hex(x) for x in pgs])
for mult in (1,2,4):
    cva=vm+10*page_size+(pgs[10]&0x7fff)*mult
    print("mult",mult,"start",hex(cva))
    for step in range(12):
        o=va2off(cva)
        if o is None: print("  OOB"); break
        val=struct.unpack_from("<Q",RAW,o)[0]
        bind=(val>>62)&1; auth=(val>>63)&1; nxt=(val>>51)&0x7ff
        ord24=val&0xffffff; ord16=val&0xffff; zero8=(val>>24)&0xff; zero16=(val>>16)&0xffff
        print(f"  {cva:#x} val={val:#018x} bind={bind} auth={auth} next={nxt} o24={ord24} o16={ord16} z8={zero8:#x} z16={zero16:#x}")
        if nxt==0: break
        cva+=nxt*8
