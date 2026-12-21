"""Dump the full MAD lockdown dispatcher (___init_lockdown_server_block_invoke
@0x1002e55c0) looking for the unknown-command fallback, plus uint32 fragment
searches for the format-string VA.
"""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
data = open(BIN, "rb").read()
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

# --- uint32 fragments
for val, name in ((0x003b6578, "low24"), (0x03b6578, "low23"), (0x1003b6578, "full-va32")):
    val &= 0xFFFFFFFF
    pat = struct.pack("<I", val)
    j = data.find(pat)
    locs = []
    while j >= 0:
        locs.append(hex(0x100000000 + j))
        j = data.find(pat, j + 1)
    print(f"{name} {val:#x}: n={len(locs)} {locs[:30]}")

# --- dump dispatcher in full: walk bl targets to bound it; just dump 1500 ins
def dump(va, n, label):
    print(f"\n=== {label} {va:#x} ({n} ins) ===")
    code = data[va - 0x100000000: va - 0x100000000 + n * 4]
    out = []
    for ins in md.disasm(code, va):
        out.append(f"  {ins.address:#x}: {ins.mnemonic}\t{ins.op_str}")
    print("\n".join(out))
    return out

# the dispatcher: find its extent by scanning for RET then next PACIBSP
start = 0x1002e55c0
off0 = start - 0x100000000
rets = []
for i in range(0, 0x4000, 4):
    w = struct.unpack_from("<I", data, off0 + i)[0]
    # RET = 0xD65F03C0 (ret), also pacibsp = 0xD503237F
    if w == 0xD65F03C0:
        rets.append(start + i)
    if w == 0xD503237F and i > 0x40:
        print(f"next pacibsp at {start + i:#x}")
        break
print("rets in first 0x4000:", [hex(r) for r in rets[:20]])

# dump 0x1002e55c0 .. first ret region chunks; look for 'unknown' handling:
# print only lines with interesting operands (bl, adrp to 0x1003b6, cbz/tbz)
ins_all = dump(0x1002e55c0, 900, "dispatcher-full")
print("\n--- filtered (bl / 0x1003b6 / error-ish) ---")
for line in ins_all:
    if "\tbl\t" in line or "0x1003b6" in line or "0x1003b5" in line:
        print(line)
