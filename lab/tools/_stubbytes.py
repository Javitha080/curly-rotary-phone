import pathlib,struct
BIN=r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RAW=pathlib.Path(BIN).read_bytes()
def va2off(va):
    ncmds=struct.unpack_from("<I",RAW,16)[0];off=32;SEG=[]
    for _ in range(ncmds):
        c,s=struct.unpack_from("<II",RAW,off)
        if c==0x19:
            nm=RAW[off+8:off+24].split(b"\x00")[0].decode();vm,vs,fo,fs=struct.unpack_from("<QQQQ",RAW,off+24);SEG.append((nm,vm,vs,fo,fs))
        off+=s
    for _n,vm,vs,fo,fs in SEG:
        if vm<=va<vm+vs and va-vm<fs: return fo+(va-vm)
for va in (0x10034ec3c,0x10034ec2c,0x10034ec4c):
    o=va2off(va)
    print(hex(va), hex(o), RAW[o:o+16].hex())
