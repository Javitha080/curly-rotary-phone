import struct, re
BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RAW = open(BIN,"rb").read()
ncmds = struct.unpack_from("<I", RAW, 16)[0]
o=32; found=None
for _ in range(ncmds):
    cmd,sz = struct.unpack_from("<II", RAW, o)
    if cmd == 0x80000034: found=(o,sz)
    o+=sz
o,sz = found
data_off, data_size = struct.unpack_from("<II", RAW, o+8)
hdr = RAW[data_off:data_off+data_size]
ver, starts_off, imports_off, symbols_off, imports_count, ifmt, sfmt = struct.unpack_from("<IIIIIII", hdr, 0)
names=[]
p=imports_off
for i in range(imports_count):
    w = struct.unpack_from("<I", hdr, p)[0]; p+=4
    no = w >> 9
    e = hdr.index(b"\x00", symbols_off+no)
    names.append(hdr[symbols_off+no:e].decode())
print("total imports:", len(names))
print("\n-- matches variant/internal/gestalt/variant --")
for n in names:
    if re.search(r'variant|internal|gestalt|Gestalt|os_variant', n): print("  ", n)
print("\n-- matches log/syslog --")
for n in names:
    if re.search(r'log', n, re.I): print("  ", n)
print("\n-- matches device/tree/io registry --")
for n in names:
    if re.search(r'IOService|IORegistry|device.?tree', n, re.I): print("  ", n)
