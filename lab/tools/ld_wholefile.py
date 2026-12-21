"""Whole-file scan: every 8-byte-aligned qword (and 4-aligned in __text)
whose chained decode equals a wrapper VA.  Maps hits to section+offset so
we can identify the container and then find refs to the container.

Read-only.  usage: python ld_wholefile.py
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

WRAPPERS = {
    0x1000CF190: "SetupDone",
    0x1000CF1D0: "SetupFinishedAllSteps",
    0x1000CFC90: "SetProhibited",
}

m = M.MachO(str(BIN))
data = m.data


def decode_ptr(v: int) -> int:
    return (v & 0xFFFFFFFF) | TEXT_BASE


def section_of(off: int) -> str:
    for s in m.sections:
        so = s.get("offset")
        if so is None:
            try:
                so = m.vm_to_off(s["addr"])
            except Exception:
                continue
        if so <= off < so + s["size"]:
            return f"{s.get('seg','?')}/{s.get('name','?')}"
    return "?"


# sections overview (print all this time)
print("all sections:")
for s in m.sections:
    print(f"   {s.get('seg','?'):>12}/{s.get('name','?'):<20} "
          f"addr={s.get('addr'):#x} size={s.get('size')} off={s.get('offset')}")

print("\nhits (8-aligned whole file):")
for off in range(0, len(data) - 7, 8):
    v = struct.unpack_from("<Q", data, off)[0]
    d = decode_ptr(v)
    if d in WRAPPERS:
        print(f"   fileoff {off:#x} [{section_of(off)}] -> {WRAPPERS[d]} raw={v:#x}")

# also 4-aligned within __text (literal pools can be 4-aligned)
text = next(s for s in m.sections if s["name"] == "__text")
toff = text.get("offset") or m.vm_to_off(text["addr"])
tblob = data[toff:toff + text["size"]]
print("\nhits (4-aligned in __text):")
for off in range(0, len(tblob) - 3, 4):
    v = struct.unpack_from("<I", tblob, off)[0]
    if v in (0x0CF190, 0x0CF1D0, 0x0CFC90):  # low-32 of wrappers
        full = struct.unpack_from("<Q", tblob, off)[0] if off + 8 <= len(tblob) else 0
        print(f"   text+{off:#x} (va {text['addr']+off:#x}) word={v:#x} qword={full:#x}")
