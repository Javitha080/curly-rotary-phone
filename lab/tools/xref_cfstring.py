"""Resolve C-string references through __cfstring objects.

In this chained-fixup binary a __cfstring entry stores its characters pointer
as an image offset (low 32 bits), not a raw VA:
    characters = 0x100000000 + (qword_at_+16 & 0xFFFFFFFF)

So a code reference to a format string looks like:
    adrp  xN, #page(cfstring_obj)
    add   xN, xN, #off(cfstring_obj)      <- materialises the OBJECT
and the object's +16 field names the actual __cstring.

This script inverts that: for each wanted __cstring, find its __cfstring
wrapper(s), then byte-scan for adrp+add pairs materialising those wrappers.
"""
from __future__ import annotations

import struct

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
IMAGE_BASE = 0x100000000
CF_START, CF_END = 0x1003ec528, 0x1003f9bc8
CSTR_START, CSTR_END = 0x1003b4403, 0x1003c3581

data = open(BIN, "rb").read()
n = (len(data) // 4) * 4
words = struct.unpack_from("<%dI" % (n // 4), data, 0)


def se(val: int, bits: int) -> int:
    sign = 1 << (bits - 1)
    return (val & (sign - 1)) - (val & sign)


def cstr_at(va: int, limit: int = 300) -> str | None:
    off = va - IMAGE_BASE
    if not (0 <= off < len(data)):
        return None
    end = data.find(b"\x00", off, off + limit)
    if end < 0:
        return None
    return data[off:end].decode("utf-8", "replace")


def cfstring_map() -> dict[int, tuple[str | None, int]]:
    """{cfstring_obj_va: (characters_string, length)}"""
    out = {}
    for a in range(CF_START, CF_END, 32):
        off = a - IMAGE_BASE
        if off + 32 > len(data):
            break
        q16 = struct.unpack_from("<Q", data, off + 16)[0]
        ln = struct.unpack_from("<Q", data, off + 24)[0]
        chars = IMAGE_BASE + (q16 & 0xFFFFFFFF)
        s = cstr_at(chars) if CSTR_START <= chars < CSTR_END else None
        out[a] = (s, ln)
    return out


def find_add_imm(imm12: int) -> list[int]:
    want = 0x91000000 | ((imm12 & 0xFFF) << 10)
    return [IMAGE_BASE + i * 4 for i, w in enumerate(words)
            if (w & 0xFFFFFC00) == want]


def find_adrp(page: int) -> list[int]:
    out = []
    for i, w in enumerate(words):
        if (w & 0x9F000000) != 0x90000000:
            continue
        immhi = (w >> 5) & 0x7FFFF
        immlo = (w >> 29) & 0x3
        pc = IMAGE_BASE + i * 4
        if (pc & ~0xFFF) + (se((immhi << 2) | immlo, 21) << 12) == page:
            out.append(pc)
    return out


def find_adr(target: int) -> list[int]:
    out = []
    for i, w in enumerate(words):
        if (w & 0x9F000000) != 0x10000000:
            continue
        immhi = (w >> 5) & 0x7FFFF
        immlo = (w >> 29) & 0x3
        pc = IMAGE_BASE + i * 4
        if pc + se((immhi << 2) | immlo, 21) == target:
            out.append(pc)
    return out


def refs_to(obj: int) -> list[tuple[int, int]]:
    """All (adrp_site, add_site) pairs materialising `obj`."""
    page, imm = obj & ~0xFFF, obj & 0xFFF
    adrp, adds = find_adrp(page), set(find_add_imm(imm))
    pairs = [(a, b) for a in adrp for b in adds if 0 < b - a <= 8]
    adr = [(a, a) for a in find_adr(obj)]
    return pairs + adr


def main() -> int:
    cfmap = cfstring_map()
    print(f"decoded {len(cfmap)} __cfstring entries")

    targets = [
        "Hactivation is enabled, short circuiting activation state to Activated.",
        "Could not find an activation record.",
        "Request missing required key: %@",
        "Activation record is missing the account token XML.",
        "Failed to receive request from host: 0x%08x",
        "Failed to activate device.",
        "Failed to validate activation record with factory certificates.",
        "Failed to verify activation record certificate.",
        "Failed to verify account token signature.",
    ]

    for t in targets:
        wrappers = [va for va, (s, _ln) in cfmap.items() if s == t]
        print(f"\n=== {t!r}")
        if not wrappers:
            print("    (no __cfstring wrapper)")
            continue
        for w in wrappers:
            print(f"    wrapper __cfstring @ 0x{w:x}")
            sites = refs_to(w)
            print(f"      code refs: {len(sites)}")
            for a, b in sites[:20]:
                print(f"        adrp 0x{a:x}  add/adr 0x{b:x}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
