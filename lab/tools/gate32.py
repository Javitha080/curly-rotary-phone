"""gate32 - context of the three 'Options' readers plus _handle_activate's
option dict indexing.
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import fixups  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True


def read_cstr(va, limit=140):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""


def dec(v):
    if (v >> 62) & 1:
        return None
    return (v & 0xFFFFFFFF) | 0x100000000


def annot(v):
    notes = []
    try:
        kind, payload = fixups.slot(v)[:2]
        if kind in ("rebase", "auth-rebase"):
            s = fixups.cfstring_at(payload)
            if s:
                notes.append(f"cfstr {s!r}")
    except Exception:
        pass
    if not notes:
        s = read_cstr(v, 60)
        if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
            notes.append(f"str {s!r}")
    return ("  ; " + " ".join(notes)) if notes else ""


def window(start, end, title):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    o = m.vm_to_off(start)
    regs = {}
    for ins in md.disasm(data[o:o + (end - start)], start):
        p = [x.strip() for x in ins.op_str.split(",")]
        ann = ""
        if ins.mnemonic == "adrp":
            try:
                regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "adr":
            try:
                regs[p[0]] = int(p[1].lstrip("#"), 16)
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and p[2].startswith("#"):
            b = regs.get(p[1])
            if isinstance(b, int):
                try:
                    v = b + int(p[2][1:], 16)
                    regs[p[0]] = v
                    ann = annot(v)
                except Exception:
                    regs[p[0]] = None
        elif ins.mnemonic in ("ldr", "ldur") and "[" in ins.op_str:
            try:
                rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
                inner = rest[1:-1] if rest.startswith("[") else ""
                if ", #" in inner:
                    b, i2 = inner.split(", #")
                    imm = int(i2, 16) if i2.startswith("0x") else int(i2)
                else:
                    b, imm = inner.strip().rstrip("]"), 0
                bv = regs.get(b.strip())
                if isinstance(bv, int):
                    ann = annot(bv + imm)
            except Exception:
                pass
        elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            try:
                n = m.stub_name(int(ins.op_str.lstrip("#"), 16))
                if isinstance(n, str):
                    ann = f"  ; {n}"
            except Exception:
                pass
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")


window(0x1002E58A0, 0x1002E59E0, "Options reader 1 (dispatcher)")
window(0x1002ED5A0, 0x1002ED680, "Options reader 2")
window(0x10031C6F0, 0x10031C7C0, "Options reader 3")
window(0x1002FD0F0, 0x1002FD1D0, "_handle_activate option reads")
