"""1. identify func 0x1002d9d30: head, log strings, BL callers, gates
2. annotate _dealwith_activation second Activated write 0x1002f4500-0x1002f4620
3. resolve pool 0x1003d1670 (key near write) and value 0x1003fb040
4. resolve pool 0x1003d16c8 / 0x1003d1950 / 0x1003d1958 (performMigration sets)
"""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
bind_by_addr = m.bind_slots if isinstance(m.bind_slots, dict) else {}

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=200):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

def resolve_slot(slot_addr):
    try:
        v = qword(slot_addr)
        if v == 0:
            return "(null)"
        # cfstring struct?
        s = read_cstr(dec(qword(dec(v) + 16)) if False else 0)  # placeholder
    except Exception:
        pass
    try:
        v = qword(slot_addr)
        dv = dec(v)
        # try as cfstring struct directly
        p = dec(qword(dv + 16))
        s = read_cstr(p)
        if s and len(s) > 1 and all(32 <= ord(c) < 127 for c in s):
            return f"CFString {s!r} (struct {dv:#x})"
        # try as cstring directly
        s = read_cstr(dv)
        if s and len(s) > 1 and all(32 <= ord(c) < 127 for c in s):
            return f"cstring {s!r}"
    except Exception:
        pass
    return f"raw {qword(slot_addr):#x}"

def annotate(start, end, title, mark_addrs=()):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    o = m.vm_to_off(start)
    regs = {}
    for ins in md.disasm(data[o:o + (end - start)], start):
        ann = ""
        p = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp":
            try:
                regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
            b_ = regs.get(p[1])
            if isinstance(b_, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v_
                    s = read_cstr(v_, 90)
                    if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; str {s!r}"
                    else:
                        try:
                            pv = dec(qword(v_))
                            s2 = read_cstr(pv, 90)
                            if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                                ann = f"  ; cfstr {s2!r}"
                            else:
                                r = resolve_slot(v_)
                                if not r.startswith("raw"):
                                    ann = f"  ; slot {r}"
                                else:
                                    bn = bind_by_addr.get(v_)
                                    if bn:
                                        ann = f"  ; bind {bn}"
                        except Exception:
                            pass
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = None
        elif ins.mnemonic in ("ldr", "ldur"):
            try:
                rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
                if rest.startswith("[") and rest.endswith("]"):
                    inner = rest[1:-1]
                    if ", #" in inner:
                        b, is_ = inner.split(", #")
                        immv = int(is_, 16) if is_.startswith("0x") else int(is_)
                    else:
                        b, immv = inner.strip(), 0
                    bv = regs.get(b)
                    if isinstance(bv, int):
                        tgt = bv + immv
                        try:
                            pv = dec(qword(tgt))
                            s2 = read_cstr(pv, 90)
                            if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                                ann = f"  ; = {s2!r}"
                                regs[p[0]] = pv
                            else:
                                r = resolve_slot(tgt)
                                if not r.startswith("raw"):
                                    ann = f"  ; slot {r}"
                                    regs[p[0]] = None
                                else:
                                    bn = bind_by_addr.get(tgt)
                                    if bn:
                                        ann = f"  ; bind {bn}"
                                    regs[p[0]] = None
                        except Exception:
                            regs[p[0]] = None
                    else:
                        regs[p[0]] = None
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "mov" and len(p) == 2:
            if p[1].startswith("#"):
                try:
                    regs[p[0]] = int(p[1][1:], 0)
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = regs.get(p[1])
        elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            nm = stub(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        mark = " <<<" if ins.address in mark_addrs else ""
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")

def find_start(anchor, maxback=0x9000):
    for back in range(0, maxback, 4):
        va = anchor - back
        if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
            return va
    return None

def bl_callers(target):
    hits = []
    o0 = m.vm_to_off(TEXT)
    for off4 in range(0, 0x3D0000 - 4, 4):
        w = struct.unpack_from("<I", data, o0 + off4)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm26 = w & 0x3FFFFFF
            if imm26 & (1 << 25):
                imm26 -= (1 << 26)
            if TEXT + off4 + imm26 * 4 == target:
                hits.append(TEXT + off4)
    return hits

# ---- 1. func 0x1002d9d30 ----
FS = 0x1002D9D30
# find end: next pacibsp after start
end = None
for va in range(FS + 4, FS + 0x3000, 4):
    if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
        end = va
        break
print(f"func 0x1002d9d30 end ~ {end and hex(end)}")
annotate(FS, min(FS + 0x1C0, end or FS + 0x1C0), "func 0x1002d9d30 head")

print("\n== log/cstring refs inside func 0x1002d9d30 ==")
o = m.vm_to_off(FS)
regs = {}
for ins in md.disasm(data[o:o + (end - FS)], FS):
    p = [x.strip() for x in ins.op_str.split(",")]
    if ins.mnemonic == "adrp":
        try:
            regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
        except Exception:
            regs[p[0]] = None
    elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
        b_ = regs.get(p[1])
        if isinstance(b_, int):
            try:
                imm_s = ins.op_str.split(", ")[2][1:]
                v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                regs[p[0]] = v_
                s = read_cstr(v_, 120)
                if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                    print(f"  {ins.address:#x} str {s!r}")
            except Exception:
                regs[p[0]] = None
        else:
            regs[p[0]] = None

print("\n== BL callers of 0x1002d9d30 ==")
for c in bl_callers(FS):
    fs = find_start(c)
    print(f"  {c:#x} in func {fs and hex(fs)}")
    annotate(c - 0x40, c + 0x30, f"caller {c:#x}", mark_addrs=(c,))

# ---- 2. second Activated write in _dealwith_activation ----
annotate(0x1002F4500, 0x1002F4620, "_dealwith_activation second Activated write", mark_addrs=(0x1002F45A8,))

# ---- 3/4. pool slots ----
print("\n== pool slots ==")
for addr in (0x1003D1670, 0x1003D16C8, 0x1003D1950, 0x1003D1958, 0x1003D16D0, 0x1003D16D8, 0x1003D1678):
    print(f"  {addr:#x}: {resolve_slot(addr)}")
print(f"  value 0x1003fb040: {bind_by_addr.get(0x1003FB040) or resolve_slot(0x1003FB040)}")
