"""Given a literal, find its __cfstring wrapper, all code refs, and the
disassembly window around each ref (annotating adrp+add -> cfstring)."""
from __future__ import annotations

import struct
import sys

import capstone

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
IMAGE_BASE = 0x100000000
CF_START, CF_END = 0x1003ec528, 0x1003f9bc8
CSTR_START, CSTR_END = 0x1003b4403, 0x1003c3581

data = open(BIN, "rb").read()
n = (len(data) // 4) * 4
words = struct.unpack_from("<%dI" % (n // 4), data, 0)
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True


def se(v, b):
    s = 1 << (b - 1)
    return (v & (s - 1)) - (v & s)


def cstr_at(va, limit=400):
    off = va - IMAGE_BASE
    if not (0 <= off < len(data)):
        return None
    e = data.find(b"\x00", off, off + limit)
    return data[off:e].decode("utf-8", "replace") if e >= 0 else None


def cfstring_map():
    out = {}
    for a in range(CF_START, CF_END, 32):
        off = a - IMAGE_BASE
        if off + 32 > len(data):
            break
        q16 = struct.unpack_from("<Q", data, off + 16)[0]
        chars = IMAGE_BASE + (q16 & 0xFFFFFFFF)
        s = cstr_at(chars) if CSTR_START <= chars < CSTR_END else None
        if s:
            out.setdefault(s, []).append(a)
    return out


def find_add_imm(imm12):
    want = 0x91000000 | ((imm12 & 0xFFF) << 10)
    return [IMAGE_BASE + i * 4 for i, w in enumerate(words)
            if (w & 0xFFFFFC00) == want]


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


def find_adr(target):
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


def refs_to(obj):
    page, imm = obj & ~0xFFF, obj & 0xFFF
    adrp, adds = find_adrp(page), set(find_add_imm(imm))
    pairs = [(a, b) for a in adrp for b in adds if 0 < b - a <= 8]
    return pairs + [(a, a) for a in find_adr(obj)]


def window(start, before=56, after=40):
    s = start - before
    ins = list(md.disasm(data[s - IMAGE_BASE: s - IMAGE_BASE + before + after], s))
    regs = {}
    for insn in ins:
        if insn.mnemonic == "adrp":
            try:
                regs[insn.op_str.split(",")[0].strip()] = int(insn.op_str.split("#")[1], 16)
            except Exception:  # noqa: BLE001
                pass
        mark = "  >>> " if insn.address == start else "       "
        line = f"{mark}{insn.address:08x}  {insn.mnemonic:8s} {insn.op_str}"
        if insn.mnemonic == "add":
            ops = [o.strip() for o in insn.op_str.split(",")]
            if len(ops) >= 3 and ops[1] in regs and "#" in ops[2]:
                try:
                    imm = int(ops[2].lstrip("#"), 16)
                except Exception:  # noqa: BLE001
                    imm = None
                if imm is not None:
                    tgt = regs[ops[1]] + imm
                    if CSTR_START <= tgt < CSTR_END:
                        line += f"    ; cstring {cstr_at(tgt)!r}"
                    elif CF_START <= tgt < CF_END:
                        off = tgt - IMAGE_BASE
                        q16 = struct.unpack_from("<Q", data, off + 16)[0]
                        cs = cstr_at(IMAGE_BASE + (q16 & 0xFFFFFFFF))
                        if cs:
                            line += f"    ; cfstring {cs!r}"
        print(line)


def main() -> int:
    if len(sys.argv) < 2:
        print("usage: xref_str.py <literal>")
        return 2
    needle = sys.argv[1]
    cfmap = cfstring_map()

    wrappers = cfmap.get(needle, [])
    print(f"__cfstring wrappers for {needle!r}: "
          f"{[hex(w) for w in wrappers] or 'NONE'}")

    # also allow direct C-string refs
    direct = []
    pos = 0
    b = needle.encode()
    while True:
        i = data.find(b, pos)
        if i < 0:
            break
        direct.append(IMAGE_BASE + i)
        pos = i + 1
    print(f"raw __cstring occurrences: {[hex(v) for v in direct]}")

    sites = []
    for w in wrappers:
        sites += refs_to(w)
    for v in direct:
        sites += refs_to(v)
    sites = sorted(set(sites))
    print(f"code refs: {len(sites)}")
    for a, _b in sites:
        print(f"\n{'='*76}\nref at 0x{a:x}")
        window(a)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
