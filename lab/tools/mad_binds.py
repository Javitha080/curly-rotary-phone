"""Dump EVERY ___CFConstantStringClassReference bind in mobileactivationd
(complete command/key vocabulary — the earlier dump stopped at 0x1003f43e8).
Resolves each struct (bind addr = struct start, ptr at +16, len at +24).
"""
from __future__ import annotations
import pathlib, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000

def qword(va):
    import struct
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

slots = m.bind_slots
print(f"total bind slots: {len(slots)}")

def entry_fields(s):
    if isinstance(s, dict):
        return s
    if isinstance(s, (tuple, list)):
        return {"raw": s}
    d = {}
    for a in ("addr", "address", "va", "slot", "offset", "class", "class_name",
              "name", "symbol", "ordinal", "kind", "type", "target"):
        v = getattr(s, a, None)
        if v is not None:
            d[a] = v
    if not d:
        d["repr"] = repr(s)
    return d

hits = []
for addr, name in slots.items():
    if "CFConstantString" not in str(name):
        continue
    if addr < TEXT:
        addr += TEXT
    try:
        ptr = dec(qword(addr + 16))
        ln = qword(addr + 24)
        sstr = read_cstr(ptr, int(ln)) if 0 < ln < 400 else ""
        hits.append((addr, sstr))
    except Exception as e:
        hits.append((addr, f"<err {e}>"))

print(f"CFConstantString binds: {len(hits)}")
for addr, s in sorted(hits, key=lambda x: (x[0] is None, x[0] or 0)):
    a = f"{addr:#x}" if isinstance(addr, int) else "?"
    print(f"  {a}  {s!r}")
