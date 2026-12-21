"""Find every site materialising a given address via adrp+add OR adrp+ldr.

adrp+add materialises C strings / __cfstring objects directly.
adrp+ldr materialises __objc_selrefs and other pointer slots.
"""
from __future__ import annotations

import struct
import sys

import capstone

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
IMAGE_BASE = 0x100000000
CF_START, CF_END = 0x1003ec528, 0x1003f9bc8
CSTR_START, CSTR_END = 0x1003b4403, 0x1003c3581
METHNAME_START, METHNAME_END = 0x1003c3581, 0x1003c7605

data = open(BIN, "rb").read()
n = (len(data) // 4) * 4
words = struct.unpack_from("<%dI" % (n // 4), data, 0)
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True


def se(v, b):
    s = 1 << (b - 1)
    return (v & (s - 1)) - (v & s)


def cstr(va, limit=300):
    off = va - IMAGE_BASE
    if not (0 <= off < len(data)):
        return None
    e = data.find(b"\x00", off, off + limit)
    return data[off:e].decode("utf-8", "replace") if e >= 0 else None


def selname(selref_va):
    if not (0x1003fd930 <= selref_va < 0x1003fe9f8):
        return None
    q = struct.unpack_from("<Q", data, selref_va - IMAGE_BASE)[0]
    p = IMAGE_BASE + (q & 0xFFFFFFFF)
    if METHNAME_START <= p < METHNAME_END:
        return cstr(p)
    return None


def cfstr(va):
    if not (CF_START <= va < CF_END):
        return None
    off = va - IMAGE_BASE
    q = struct.unpack_from("<Q", data, off + 16)[0]
    p = IMAGE_BASE + (q & 0xFFFFFFFF)
    return cstr(p) if CSTR_START <= p < CSTR_END else None


def find_adrp(page):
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


def find_imm(imm12, kind="add"):
    if kind == "add":
        want = 0x91000000 | ((imm12 & 0xFFF) << 10)
        return [IMAGE_BASE + i * 4 for i, w in enumerate(words)
                if (w & 0xFFFFFC00) == want]
    # ldr (unsigned offset, 64-bit): imm12 field is imm/8 (scale 3)
    imm12_field = (imm12 & 0xFFF) >> 3
    want = 0xF9400000 | (imm12_field << 10)
    return [IMAGE_BASE + i * 4 for i, w in enumerate(words)
            if (w & 0xFFC00000) == 0xF9400000 and (w & 0x3FFC00) == (want & 0x3FFC00)]


def refs(target, window=8):
    page, imm = target & ~0xFFF, target & 0xFFF
    adrp = find_adrp(page)
    out = []
    for kind in ("add", "ldr"):
        for b in find_imm(imm, kind):
            for a in adrp:
                if 0 < b - a <= window:
                    out.append((a, b, kind))
    return sorted(set(out))


def describe(site):
    """Disassemble a small window and annotate."""
    s = site - 40
    lines = []
    for i in md.disasm(data[s - IMAGE_BASE: s - IMAGE_BASE + 96], s):
        mark = "  >>> " if i.address == site else "       "
        txt = f"{mark}{i.address:08x}  {i.mnemonic:8s} {i.op_str}"
        if i.mnemonic == "bl":
            txt += "    ; call"
        lines.append(txt)
    return "\n".join(lines)


def main() -> int:
    targets = {
        0x1003fd9c0: "selector activationNonce (get)",
        0x1003fe2a8: "selector setActivationNonce: (set)",
        0x1003fd9c8: "selector activationSessionClientName",
    }
    for va, label in targets.items():
        print(f"\n{'='*76}\n{label}  @ 0x{va:x}")
        sites = refs(va)
        print(f"  materialising sites: {len(sites)}")
        for a, b, kind in sites:
            print(f"\n  adrp 0x{a:x} + {kind} 0x{b:x}")
            print("   " + describe(b).replace("\n", "\n   "))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
