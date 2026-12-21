import pathlib, struct
BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
data = pathlib.Path(BIN).read_bytes()
ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x19:
        segname = data[off+8:off+24].split(b"\0")[0].decode()
        nsects = struct.unpack_from("<I", data, off+64)[0]
        so = off+72
        for _s in range(nsects):
            sname = data[so:so+16].split(b"\0")[0].decode()
            addr, size = struct.unpack_from("<QQ", data, so+32)
            print(f"{segname}.{sname}  {hex(addr)} +{hex(size)}")
            so += 80
    off += cmdsz
