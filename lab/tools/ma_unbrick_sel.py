"""Resolve pools 0x1003d1668 / 0x1003d1340 (unbrick gate strings) +
find selector 'unbrickDeviceWithCompletionBlock:' method + protocol refs."""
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

def read_cstr(va, limit=300):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

for pool in (0x1003D1668, 0x1003D1340, 0x1003D1120, 0x1003D1278):
    raw = qword(pool)
    pv = dec(raw)
    # could be cstring directly or CFString struct
    s = read_cstr(pv, 120)
    ok = bool(s) and all(32 <= ord(c) < 127 for c in s) and len(s) > 2
    if ok:
        print(f"pool {pool:#x}: -> {pv:#x} {s!r}")
    else:
        # try as struct
        try:
            ptr = dec(qword(pv + 16))
            ln = qword(pv + 24)
            s2 = read_cstr(ptr, int(ln)) if 0 < ln < 400 else ""
            print(f"pool {pool:#x}: raw={raw:#x} pv={pv:#x} struct? {s2!r}")
        except Exception as e:
            print(f"pool {pool:#x}: raw={raw:#x} pv={pv:#x} (not cstr: {e})")

# selector xrefs
sel = b"unbrickDeviceWithCompletionBlock:\x00"
i = data.find(sel)
print(f"\nselector cstring @ {TEXT + i:#x}" if i != -1 else "\nselector not found")

# who references the selector: via selrefs (pointer slots in __DATA_CONST) or
# direct adrp/add in msgSend$... stubs? selectors referenced via __objc_selrefs
# (rebase slots). find slots holding low32 of selector addr
if i != -1:
    want = (TEXT + i) & 0xFFFFFFFF
    pat = struct.pack("<I", want)
    p = 0
    while True:
        j = data.find(pat, p)
        if j == -1:
            break
        if j % 8 == 0 and (struct.unpack_from("<Q", data, j)[0] & 0xFFFFFFFF) == want:
            for seg in m.segments:
                if seg["fileoff"] <= j < seg["fileoff"] + seg["filesize"]:
                    print(f"  slot @ {seg['vmaddr'] + (j - seg['fileoff']):#x}")
                    break
        p = j + 1

# also list all selectors containing 'brick' or 'nbrick'
pos = 0
print("\nselectors containing 'rick':")
while True:
    k = data.find(b"rick", pos)
    if k == -1:
        break
    s = k
    while s > 0 and 32 <= data[s - 1] < 127:
        s -= 1
    e = k
    while e < len(data) and 32 <= data[e] < 127:
        e += 1
    cand = data[s:e].decode()
    if cand.endswith(":") or "Device" in cand:
        print(f"  {TEXT + s:#x}: {cand!r}")
    pos = k + 1
