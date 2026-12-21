"""gate30 - who builds handle_activate's options + dispatcher slot semantics.

(1) 0x1002e5e64: the only code ref to the HandleActivationInfoRequest slot
(2) caller 0x10032d0f4 and 0x10032f680 contexts; find function starts
(3) data tables at 0x100420380 / 0x100437dd0 holding 0x1002fce30
(4) cstrings/selectors inside each caller's function window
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


def qword(va):
    try:
        return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception:
        return 0


def dec(v):
    if (v >> 62) & 1:
        return None
    return (v & 0xFFFFFFFF) | 0x100000000


def resolve_slot(va):
    pv = dec(qword(va))
    if not pv:
        return None
    best = None
    for i in range(4):
        s = read_cstr(dec(qword(pv + i * 8)) or 0, 90)
        if s and len(s) >= 2 and (best is None or len(s) > len(best)):
            best = s
    return best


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
        elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
            b = regs.get(p[1])
            if isinstance(b, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v = b + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v
                    ann = annotate_va(v)
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = None
        elif ins.mnemonic in ("ldr", "ldur", "str", "stur") and "[" in ins.op_str:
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
                    tgt = bv + imm
                    ann = annotate_va(tgt, deref=True)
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


def annotate_va(v, deref=False):
    notes = []
    if 0x1003D1000 <= v < 0x1003D4000:
        nm = resolve_slot(v)
        if nm:
            notes.append(f"slot '{nm}'")
    elif 0x1003FB000 <= v < 0x1003FC000:
        nm = resolve_slot(v)
        notes.append(f"global {v:#x}" + (f" ({nm})" if nm else ""))
    else:
        s2 = fixups.cfstring_at(v)
        if s2:
            notes.append(f"cfstr {s2!r}")
        else:
            s2 = read_cstr(v, 80)
            if s2 and len(s2) > 3 and all(32 <= ord(c) < 127 for c in s2):
                notes.append(f"str {s2!r}")
    if deref:
        pv = dec(qword(v))
        if pv:
            s2 = read_cstr(pv, 80)
            if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                notes.append(f"= {s2!r}")
    return ("  ; " + " ".join(notes)) if notes else ""


def fn_start(va, back=0x1200):
    lo = max(0x100000000, va - back)
    o = m.vm_to_off(lo)
    last = None
    for ins in md.disasm(data[o:o + (va - lo)], lo):
        if ins.mnemonic in ("pacibsp", "paciasp"):
            last = ins.address
    return last


def strings_in(start, end, limit=24):
    seen = []
    o = m.vm_to_off(start)
    cur = []
    cur_start = None
    for i, b in enumerate(data[o:o + (end - start)]):
        if 32 <= b < 127:
            if not cur:
                cur_start = start + i
            cur.append(chr(b))
        else:
            if len(cur) >= 6:
                seen.append((cur_start, "".join(cur)))
            cur = []
    for va, s in seen[:limit]:
        print(f"    {va:#x}  {s!r}")


# (1) dispatcher site
window(0x1002E5DC0, 0x1002E5F00, "(1) dispatcher slot ref")
s = fn_start(0x1002E5E64)
print(f"  dispatcher site enclosing fn start: {s:#x}" if s else "  no pacibsp found")

# (2) callers
for call in (0x10032D0F4, 0x10032F680):
    window(call - 0x110, call + 0x30, f"(2) caller {call:#x}")
    fs = fn_start(call)
    print(f"  caller {call:#x} enclosing fn start: {fs:#x}" if fs else f"  caller {call:#x}: no pacibsp found")

# (3) data tables
for va in (0x100420380, 0x100437DD0):
    print(f"\n=== (3) data table around {va:#x} ({m.section_of(va)}) ===")
    base = va - 0x20
    for i in range(12):
        a = base + i * 8
        raw = qword(a)
        dv = dec(raw)
        note = ""
        if dv:
            note = annotate_va(dv, deref=False).strip()
            if not note:
                nm = m.symbol_at(dv)
                if nm:
                    note = f"sym {nm}"
        print(f"  {a:#x}  {raw:#018x}  {note}")

# (4) strings inside caller functions (bounded)
for call in (0x10032D0F4, 0x10032F680):
    fs = fn_start(call)
    if fs:
        print(f"\n=== (4) strings in caller fn {fs:#x}..{call + 0x400:#x} ===")
        strings_in(fs, call + 0x400)
