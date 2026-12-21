"""Decode an __objc_stubs thunk to its selector name.

A stub is:
    adrp x1, #selref_page
    ldr  x1, [x1, #off]      ; -> __objc_selrefs entry
    ...
    braa x16, x17
The selref slot holds a chained-fixup pointer whose low 32 bits are an image
offset into __objc_methname.
"""
from __future__ import annotations

import struct
import sys

import capstone

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
IMAGE_BASE = 0x100000000
SELREFS_START, SELREFS_END = 0x1003fd930, 0x1003fe9f8
METHNAME_START, METHNAME_END = 0x1003c3581, 0x1003c7605

data = open(BIN, "rb").read()
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True


def cstr(va: int, limit: int = 200) -> str | None:
    off = va - IMAGE_BASE
    if not (0 <= off < len(data)):
        return None
    e = data.find(b"\x00", off, off + limit)
    return data[off:e].decode("utf-8", "replace") if e >= 0 else None


def selector_at_stub(stub: int) -> tuple[str | None, int | None]:
    insns = list(md.disasm(data[stub - IMAGE_BASE: stub - IMAGE_BASE + 64], stub))
    page = None
    for i in insns:
        if i.mnemonic == "adrp":
            try:
                page = int(i.op_str.split("#")[1], 16)
            except Exception:  # noqa: BLE001
                page = None
        elif i.mnemonic == "ldr" and page is not None and "[" in i.op_str:
            inner = i.op_str.split("[", 1)[1]
            parts = inner.split(",")
            if len(parts) >= 2 and "#" in parts[1]:
                try:
                    imm = int(parts[1].split("#")[1].strip().rstrip("]"), 16)
                except Exception:  # noqa: BLE001
                    continue
                selref = page + imm
                if SELREFS_START <= selref < SELREFS_END:
                    q = struct.unpack_from("<Q", data, selref - IMAGE_BASE)[0]
                    name_va = IMAGE_BASE + (q & 0xFFFFFFFF)
                    if METHNAME_START <= name_va < METHNAME_END:
                        return cstr(name_va), selref
                    return f"<unresolved 0x{name_va:x}>", selref
    return None, None


def main() -> int:
    for arg in sys.argv[1:]:
        va = int(arg, 16)
        name, selref = selector_at_stub(va)
        print(f"stub 0x{va:x} -> selector {name!r}  (selref 0x{selref:x})"
              if selref else f"stub 0x{va:x} -> <no selector resolved>")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
