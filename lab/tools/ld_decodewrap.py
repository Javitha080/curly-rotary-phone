"""Decode the cfstring objects actually referenced by the watch/prefs code,
and look up the cstrings the watch code passes to bl 0x10001b668.

cfstring layout: {isa(+0), flags(+8), ptr(+16), len(+24)}; ptr is
chained-fixup encoded: VA = (val & 0xFFFFFFFF) | 0x100000000.

Read-only.  usage: python ld_decodewrap.py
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


def read_cstr(va: int, n: int = 120) -> str:
    if not (cstr_va <= va < cstr_va + cstr_sec["size"]):
        return f"<not-cstring {va:#x}>"
    i = va - cstr_va
    end = data.index(b"\x00", cstr_off + i) if b"\x00" in data[cstr_off + i:cstr_off + i + n] else cstr_off + i + n
    return data[cstr_off + i:end].decode("utf-8", "replace")


def decode_ptr(v: int) -> int:
    return (v & 0xFFFFFFFF) | TEXT_BASE


def cfstring_at(va: int) -> str:
    try:
        off = m.vm_to_off(va)
    except Exception as e:
        return f"<vm_to_off failed: {e}>"
    isa, flags, ptr, ln = struct.unpack_from("<QQQQ", data, off)
    cstr = decode_ptr(ptr)
    return (f"isa={isa:#x} flags={flags:#x} len={ln} ptr={ptr:#x} "
            f"-> cstr {cstr:#x} = {read_cstr(cstr)!r}")


# cfstrings loaded by the watch/prefs code
for va in (0x1000C31A0, 0x1000CA900, 0x1000CE040, 0x1000C48A0,
           0x1000CB400, 0x1000C3740, 0x1000CE000, 0x1000CE020,
           0x1000CE060, 0x1000CE080, 0x1000CE0A0, 0x1000CC600,
           0x1000C3740, 0x1000CD000, 0x1000CF190, 0x1000CF1D0):
    print(f"cfstring {va:#x}: {cfstring_at(va)}")

# cstrings passed by watch code: 0x1000a4069, 0x1000a40a1, 0x1000a414c
print()
for va in (0x1000A4069, 0x1000A40A1, 0x1000A414C, 0x1000A3D8D,
           0x1000A3DEB, 0x1000A3DEB):
    print(f"cstr {va:#x} = {read_cstr(va)!r}")

# 4-aligned rescan for pointers to SetupDone/SetupFinishedAllSteps cstrings
print("\n4-aligned rescan for cstring ptrs:")
for off in range(0, len(data) - 3, 4):
    v = struct.unpack_from("<I", data, off)[0]
    if v in (0x0A4B6D, 0x0A4B9F, 0x0A524C):
        full = struct.unpack_from("<Q", data, off)[0] if off % 8 == 0 else v
        print(f"   fileoff {off:#x} word={v:#x} qword={full:#x}")
