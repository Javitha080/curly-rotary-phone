import struct
import sys

sys.path.insert(0, r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\tools")
import macho_tool as M

BIN = (r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\analysis\rootfs_extract"
       r"\Applications\Setup.app\Setup")
m = M.MachO(BIN)
BASE = 0x100000000

cl = next(s for s in m.sections if s["name"] == "__objc_classlist")
print(hex(cl["addr"]), cl["size"])
for i in range(0, 16, 8):
    raw = struct.unpack("<Q", m.read(cl["addr"] + i, 8))[0]
    print("raw", hex(raw), "bit63", (raw >> 63) & 1, "bit62", (raw >> 62) & 1,
          "masked", hex(raw & 0x7FFFFFFFFFF), "target", hex(BASE + (raw & 0x7FFFFFFFFFF)))
    t = BASE + (raw & 0x7FFFFFFFFFF)
    print("  read40", m.read(t, 40) is not None, "data_slot", m.read(t + 32, 8))
