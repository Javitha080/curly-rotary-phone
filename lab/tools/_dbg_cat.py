import struct
import sys

sys.path.insert(0, r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\tools")
import macho_tool as M

BIN = (r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\analysis\rootfs_extract"
       r"\Applications\Setup.app\Setup")
m = M.MachO(BIN)
BASE = 0x100000000


def u64(a):
    b = m.read(a, 8)
    return struct.unpack("<Q", b)[0] if b and len(b) == 8 else None


cat = next(s for s in m.sections if s["name"] == "__objc_catlist")
print(hex(cat["addr"]), cat["size"])
for i in range(0, min(cat["size"], 24), 8):
    slot = cat["addr"] + i
    raw = u64(slot)
    c = BASE + (raw & 0x7FFFFFFFFFF)
    print("slot", hex(slot), "raw", hex(raw), "target", hex(c))
    print("  dump", [hex(u64(c + k) or 0) for k in range(0, 56, 8)])
