"""Find every `bl` call site targeting given virtual addresses (e.g. objc stubs)."""
from __future__ import annotations

import struct
import sys

import capstone

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
IMAGE_BASE = 0x100000000
CF_START, CF_END = 0x1003ec528, 0x1003f9bc8
CSTR_START, CSTR_END = 0x1003b4403, 0x1003c3581
METHNAME_START, METHNAME_END = 0x1003c3581, 0x1003c7605
SELREF_START, SELREF_END = 0x1003fd930, 0x1003fe9f8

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
    if not (SELREF_START <= selref_va < SELREF_END):
        return None
    q = struct.unpack_from("<Q", data, selref_va - IMAGE_BASE)[0]
    p = IMAGE_BASE + (q & 0xFFFFFFFF)
    return cstr(p) if METHNAME_START <= p < METHNAME_END else None


def cfstr(va):
    if not (CF_START <= va < CF_END):
        return None
    off = va - IMAGE_BASE
    q = struct.unpack_from("<Q", data, off + 16)[0]
    p = IMAGE_BASE + (q & 0xFFFFFFFF)
    return cstr(p) if CSTR_START <= p < CSTR_END else None


def bl_targets() -> dict[int, list[int]]:
    out: dict[int, list[int]] = {}
    for i, w in enumerate(words):
        if (w & 0xFC000000) != 0x94000000:
            continue
        pc = IMAGE_BASE + i * 4
        tgt = pc + se(w & 0x3FFFFFF, 26) * 4
        out.setdefault(tgt, []).append(pc)
    return out


def annotate_window(site, before=44, after=28):
    s = site - before
    lines = []
    regs = {}
    for i in md.disasm(data[s - IMAGE_BASE: s - IMAGE_BASE + before + after], s):
        if i.mnemonic == "adrp":
            try:
                regs[i.op_str.split(",")[0].strip()] = int(i.op_str.split("#")[1], 16)
            except Exception:  # noqa: BLE001
                pass
        mark = "  >>> " if i.address == site else "       "
        txt = f"{mark}{i.address:08x}  {i.mnemonic:8s} {i.op_str}"
        if i.mnemonic == "add":
            ops = [o.strip() for o in i.op_str.split(",")]
            if len(ops) >= 3 and ops[1] in regs and "#" in ops[2]:
                try:
                    imm = int(ops[2].lstrip("#"), 16)
                except Exception:  # noqa: BLE001
                    imm = None
                if imm is not None:
                    t = regs[ops[1]] + imm
                    s2 = cfstr(t) if CF_START <= t < CF_END else (
                        cstr(t) if CSTR_START <= t < CSTR_END else None)
                    if s2:
                        txt += f"    ; {s2!r}"
        lines.append(txt)
    return "\n".join(lines)


def main() -> int:
    stubs = {
        0x10034f700: "[obj activationNonce]",
        0x100351aa0: "[obj setActivationNonce:]",
        0x10034f720: "[obj activationSessionClientName]",
        0x100351ea0: "[dict setObject:forKeyedSubscript:]",
    }
    calls = bl_targets()
    for stub, desc in stubs.items():
        sites = calls.get(stub, [])
        print(f"\n{'='*76}\n{desc}  (stub 0x{stub:x})  -> {len(sites)} call site(s)")
        for s in sites:
            print(f"\n  call at 0x{s:x}")
            print("   " + annotate_window(s).replace("\n", "\n   "))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
