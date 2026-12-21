import struct, sys
BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RAW = open(BIN,"rb").read()
ncmds = struct.unpack_from("<I", RAW, 16)[0]
o=32; found=None
for _ in range(ncmds):
    cmd,sz = struct.unpack_from("<II", RAW, o)
    if cmd == 0x80000034: found=(o,sz)
    o+=sz
print("LC_DYLD_CHAINED_FIXUPS", found)
o,sz = found
data_off, data_size = struct.unpack_from("<II", RAW, o+8)
print("data_off",hex(data_off),"size",data_size)
hdr = RAW[data_off:data_off+data_size]
ver, starts_off, imports_off, symbols_off, imports_count, imports_format, symbols_format = struct.unpack_from("<IIIIIII", hdr, 0)
print(dict(ver=ver,starts=hex(starts_off),imports=hex(imports_off),symbols=hex(symbols_off),
           count=imports_count, ifmt=imports_format, sfmt=symbols_format))
print("first 64 bytes of symbols area:", hdr[symbols_off:symbols_off+64])
print("first 32 bytes of imports area:", hdr[imports_off:imports_off+32].hex())
