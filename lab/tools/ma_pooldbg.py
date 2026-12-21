"""Debug: what's at pool 0x1003d1850, and where does 0x1003f4bd8's low32 appear?"""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=200):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

pool = 0x1003D1850
raw = qword(pool)
print(f"pool[{pool:#x}] raw={raw:#x} dec={dec(raw):#x}")
print(f"  read_cstr(dec) = {read_cstr(dec(raw))!r}")
print(f"  cfstr? ptr@+16={qword(dec(raw)+16):#x} len@+24={qword(dec(raw)+24)}")

st = 0x1003F4BD8
print(f"struct[{st:#x}] isa={qword(st):#x} q8={qword(st+8):#x} ptr_raw={qword(st+16):#x} len={qword(st+24)}")
print(f"  ptr dec = {dec(qword(st+16)):#x} str={read_cstr(dec(qword(st+16)))!r}")

# where does low32 of struct appear?
want = st & 0xFFFFFFFF
pat = struct.pack("<I", want)
p = 0
occ = []
while True:
    j = data.find(pat, p)
    if j == -1:
        break
    occ.append(j)
    p = j + 1
print(f"\nlow32 {want:#x} occurs {len(occ)}x file offsets: {[hex(x) for x in occ[:20]]}")
for j in occ:
    if j % 8 == 0:
        r = struct.unpack_from("<Q", data, j)[0]
        print(f"  @{j:#x}: qword={r:#x} low32={r & 0xFFFFFFFF:#x}")

# segments coverage
print("\nsegments:")
for seg in m.segments:
    print(f"  {seg.get('name','?')} fileoff={seg['fileoff']:#x} size={seg['filesize']:#x} vm={seg['vmaddr']:#x}")
