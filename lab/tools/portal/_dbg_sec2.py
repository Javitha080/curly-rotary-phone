import pathlib, struct, sys
sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import b1_step8 as S

b = S.Bin(S.BINS["24"])
raw = b.raw
# find __TEXT segment LC
off = 32
ncmds = struct.unpack_from("<I", raw, 16)[0]
for _ in range(ncmds):
    cmd, sz = struct.unpack_from("<II", raw, off)
    nm = raw[off + 8:off + 24].split(b"\0")[0].decode()
    if nm == "__TEXT":
        print("TEXT LC at off=%d cmdsize=%d" % (off, sz))
        nsect = struct.unpack_from("<I", raw, off + 64)[0]
        print("nsects@+64 =", nsect)
        print("hexdump off+56..off+80:", raw[off + 56:off + 80].hex())
        so = off + 72
        print("sect0 name:", raw[so:so + 16])
        print("sect0 +16..+40:", raw[so + 16:so + 40].hex())
        # maybe sections start at off+80?
        so2 = off + 80
        print("alt@+80 name:", raw[so2:so2 + 16],
              "addr:", hex(struct.unpack_from("<Q", raw, so2 + 16)[0]))
        break
    off += sz
