"""dbg_sections: print every LC_SEGMENT_64 + section_64 entry (name/flags/size)
for kernelcache.24B156.bin to find why cstring sections were not detected."""
import mmap
import pathlib
import struct

P = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")

f = open(P, "rb")
mm = mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ)
ncmds = struct.unpack_from("<I", mm, 16)[0]
print(f"magic={mm[:4].hex()} ncmds={ncmds} sizeofcmds={struct.unpack_from('<I', mm, 20)[0]}")
off = 32
for i in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", mm, off)
    if cmd == 0x19:
        segname = mm[off + 8:off + 24].split(b"\0")[0].decode()
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", mm, off + 24)
        nsects = struct.unpack_from("<I", mm, off + 64)[0]
        print(f"seg {segname!r} vm=0x{vmaddr:x}+0x{vmsize:x} file=0x{fileoff:x}+0x{filesize:x} "
              f"cmdsz={cmdsz} nsects={nsects}")
        soff = off + 72
        for s in range(min(nsects, 40)):
            sectname = mm[soff:soff + 16].split(b"\0")[0].decode()
            addr, size, fileoff = struct.unpack_from("<QQI", mm, soff + 32)
            flags = struct.unpack_from("<I", mm, soff + 64)[0]
            print(f"   sect {sectname:20s} addr=0x{addr:x} size=0x{size:x} "
                  f"off=0x{fileoff:x} flags=0x{flags:x} (type={flags & 0xff})")
            soff += 80
    off += cmdsz
mm.close()
f.close()
