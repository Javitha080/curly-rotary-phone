"""Decode the selector ref at 0x1000d45e0 (objc stub 0x1000965a0)
and the class/global refs used by fn_0x10002a924 (gate fn).

usage: python ld_gatesel.py
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\lockdownd"
)
TEXT_BASE = 0x100000000

m = M.MachO(str(BIN))
data = m.data

cstr_sec = next(s for s in m.sections if s["name"] == "__cstring")
cstr_va = cstr_sec["addr"]
cstr_off = cstr_sec.get("offset") or m.vm_to_off(cstr_va)


def read_cstr(va: int) -> str:
    if not (cstr_va <= va < cstr_va + cstr_sec["size"]):
        return ""
    i = va - cstr_va
    try:
        end = data.index(b"\x00", cstr_off + i)
    except ValueError:
        return ""
    return data[cstr_off + i:end].decode("utf-8", "replace")


def dec(v: int) -> int:
    return (v & 0xFFFFFFFF) | TEXT_BASE


def qword(va: int) -> int:
    off = m.vm_to_off(va)
    return struct.unpack_from("<Q", data, off)[0]


def resolve_ptr(va: int) -> str:
    v = qword(va)
    d = dec(v)
    # selref -> cstring
    s = read_cstr(d)
    if s and all(32 <= ord(c) < 127 for c in s[:60]):
        return f"ptr {v:#x} -> {d:#x} = {s!r}"
    return f"ptr {v:#x} -> {d:#x}"


# selector refs around 0x1000d45e0 (objc stub selectors are laid out sequentially)
print("=== selrefs 0x1000d45c0..0x1000d4620 ===")
for va in range(0x1000D45C0, 0x1000D4620, 8):
    try:
        print(f"  {va:#x}: {resolve_ptr(va)}")
    except Exception as e:
        print(f"  {va:#x}: <err {e}>")

# GOT global at 0x1000d1ca8 - check if it's in __got and what it points to
print("\n=== global holder 0x1000d1ca8 ===")
try:
    v = qword(0x1000D1CA8)
    print(f"  raw={v:#x} dec={dec(v):#x}")
except Exception as e:
    print("  err", e)

# the gate fn loaded: adrp x8, #0x1000d1000; ldr x8, [x8, #0xca8] -> 0x1000d1ca8; ldr x2, [x8]
# so x2 = *holder. holder likely = address of a global variable (e.g. _kAEActivationState... or an NSString const)
# try interpreting dec(v) as a pointer to a CFString struct or cstring
try:
    d = dec(v)
    s = read_cstr(d)
    print(f"  as cstring: {s!r}")
    # as cfstring struct
    off = m.vm_to_off(d)
    isa, flags, ptr, ln = struct.unpack_from("<QQQQ", data, off)
    print(f"  as cfstring: isa={isa:#x} flags={flags:#x} ptr={ptr:#x} len={ln}")
    if 0 < ln < 200:
        print(f"    -> {read_cstr(dec(ptr))!r}")
except Exception as e:
    print("  interpret err", e)

# also: MAEGetActivationStateWithError is imported - find its stub & any string refs
# search __objc_classrefs / class name for MobileActivation
print("\n=== class refs near 0x1000d4000 (objc_const) ===")
for va in range(0x1000D4000, 0x1000D4330, 8):
    try:
        r = resolve_ptr(va)
        if "err" not in r:
            print(f"  {va:#x}: {r}")
    except Exception:
        pass
