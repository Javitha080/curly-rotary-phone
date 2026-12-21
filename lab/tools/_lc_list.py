import pathlib,struct
BIN=r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RAW=pathlib.Path(BIN).read_bytes()
ncmds=struct.unpack_from("<I",RAW,16)[0];off=32
for _ in range(ncmds):
    c,s=struct.unpack_from("<II",RAW,off)
    print(hex(c),s)
    off+=s
