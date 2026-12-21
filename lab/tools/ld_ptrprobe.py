"""Probe the raw pointer encoding: print raw qwords at 0x1000bdce0, the
struct header at 0x1000cfc80, and scan the whole file for any 8-byte value
whose low 32 bits == 0x000cfc80 (fixup-encoded slot)."""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

print(f"raw @0x1000bdce0 = {qword(0x1000bdce0):#018x}")
print(f"raw @0x1000cfc80 = {qword(0x1000cfc80):#018x}   (isa)")
print(f"raw @0x1000cfc88 = {qword(0x1000cfc88):#018x}   (flags)")
print(f"raw @0x1000cfc90 = {qword(0x1000cfc90):#018x}   (ptr)")
print(f"raw @0x1000cfc98 = {qword(0x1000cfc98):#018x}   (len)")

hits = []
for off in range(0, len(data) - 8, 8):
    v = struct.unpack_from("<Q", data, off)[0]
    if (v & 0xFFFFFFFF) == 0x000cfc80:
        hits.append((TEXT + off, v))
print(f"\nvalues with low32 == 0x000cfc80: {len(hits)}")
for va, v in hits:
    print(f"  {va:#x} = {v:#018x}")

# also low32 == 0x000a524c (the string itself)
hits2 = []
for off in range(0, len(data) - 8, 8):
    v = struct.unpack_from("<Q", data, off)[0]
    if (v & 0xFFFFFFFF) == 0x000a524c:
        hits2.append((TEXT + off, v))
print(f"\nvalues with low32 == 0x000a524c ('SetProhibited' str): {len(hits2)}")
for va, v in hits2:
    print(f"  {va:#x} = {v:#018x}")
