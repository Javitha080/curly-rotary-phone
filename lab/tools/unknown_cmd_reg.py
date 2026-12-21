"""Find 'Received unknown command' in which binary, and dump the MAD
lockdown-registration block that consumes the command slot table
(0x1003d1500-0x1003d1638) to see which entries are gated.
"""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
data = open(BIN, "rb").read()

# --- string search
needle = b"Received unknown command"
idx = data.find(needle)
print(f"'Received unknown command' in mobileactivationd: {'YES @0x%x' % idx if idx >= 0 else 'NO'}")

# cfstring xref: cfstring struct at some VA holds ptr to cstring
# find all occurrences
pos = []
i = data.find(needle)
while i >= 0:
    pos.append(i)
    i = data.find(needle, i + 1)
print("cstring occurrences:", [hex(0x100000000 + p) for p in pos])

# --- locate references to the slot table base 0x1003d1500 (first entry ptr)
# The table entries are structs of (cstring_ptr, handler_ptr?) or arrays of pairs.
# Read first 4 entries to understand layout
base_off = 0x3d1500
print("\nraw table @0x1003d1500:")
for i in range(8):
    off = base_off + i * 8
    v = struct.unpack_from("<Q", data, off)[0]
    print(f"  +{i*8:#x}: {v:#018x}")

# --- find code referencing VA 0x1003d1500..0x1003d1638 (adrp+add or literal)
# search for ADRP+ADD pairs is complex; instead scan for the cstring ptr of
# 'GetActivationStateRequest' inside the table, get its VA, then find xrefs to
# the table via any 64-bit literal equal to table VA.
table_vas = set()
for off in range(base_off, base_off + 0x140, 8):
    table_vas.add(0x100000000 + off)

# scan whole file for little-endian 64-bit constants equal to any table VA
hits = []
blob = data
for vas in (0x1003d1500, 0x1003d1558, 0x1003d1588, 0x1003d15f0):
    pat = struct.pack("<Q", vas)
    j = blob.find(pat)
    while j >= 0:
        hits.append((hex(vas), hex(0x100000000 + j)))
        j = blob.find(pat, j + 1)
print("\nliteral xrefs to table VAs:", hits)

# --- dump registration block: dispatcher is ___init_lockdown_server_block_invoke @0x1002e55c0
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = False
def dump(va, n=240, label=""):
    print(f"\n=== {label} {va:#x} ===")
    code = data[va - 0x100000000: va - 0x100000000 + n * 4]
    for ins in md.disasm(code, va):
        print(f"  {ins.address:#x}: {ins.mnemonic}\t{ins.op_str}")

dump(0x1002e55c0, 120, "init_lockdown_server_block_invoke")
