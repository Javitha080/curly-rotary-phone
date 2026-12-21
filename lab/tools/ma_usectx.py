"""1. Find the DeviceType property-log function: pacibsp start before 0x10033b6f0,
   dump head, BL callers (is it called from init?).
2. Any adrp/add landing inside the format blob 0x1003c2d70..0x1003c2e80.
3. Contexts of remaining _use_hactivation callers:
   0x10000605c, 0x1003002e4, 0x10030101c, 0x100303090, 0x10030c560,
   0x10032e434, 0x1003323c4, 0x10033b730
   -> find enclosing pacibsp start + 12 insns before call + BL callers of that func.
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

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=300):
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

bind_by_addr = m.bind_slots if isinstance(m.bind_slots, dict) else {}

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
        elif ins.mnemonic == "adr":
            try:
                regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
            b_ = regs.get(p[1])
            if isinstance(b_, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v
                    s = read_cstr(v, 90)
                    if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; str {s!r}"
                    else:
                        try:
                            pv = dec(qword(v))
                            s2 = read_cstr(pv, 90)
                            if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                                ann = f"  ; cfstr {s2!r}"
                            else:
                                bn = bind_by_addr.get(v)
                                if bn:
                                    ann = f"  ; bind {bn}"
                        except Exception:
                            pass
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = None
        elif ins.mnemonic == "ldr":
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
                            s = read_cstr(pv, 90)
                            if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                                ann = f"  ; = {s!r}"
                                regs[p[0]] = ("s", s)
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

def find_start(anchor, maxback=0x8000):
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

# ---------- 1. property-log function ----------
ANCH = 0x10033B6F0
start = find_start(ANCH)
print(f"property-log func: start={start and hex(start)}")
if start:
    annotate(start, start + 0x100, "property-log head")
    callers = bl_callers(start)
    print(f"BL callers: {[hex(c) for c in callers]}")
    for c in callers:
        cs = find_start(c)
        print(f"  caller {c:#x} in func {cs and hex(cs)}")
        if cs:
            annotate(cs, cs + 0x60, f"head of caller-func {cs:#x}")
            up = bl_callers(cs)
            print(f"    its callers: {[hex(x) for x in up]}")

# ---------- 2. format blob refs ----------
print("\n=== adrp/add landing in 0x1003c2d70..0x1003c2e80 ===")
o0 = m.vm_to_off(TEXT)
blob_hits = []
for off4 in range(0, 0x3D0000 - 8, 4):
    w = struct.unpack_from("<I", data, o0 + off4)[0]
    if (w & 0x9F000000) == 0x90000000:
        rd = w & 0x1F
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = ((immhi << 2) | immlo)
        if imm & (1 << 20):
            imm -= (1 << 21)
        page = (TEXT + off4) & ~0xFFF
        tgt_page = page + (imm << 12)
        for k in range(1, 5):
            w2 = struct.unpack_from("<I", data, o0 + off4 + 4 * k)[0]
            if (w2 & 0xFFC00000) == 0x91000000 and ((w2 >> 5) & 0x1F) == rd:
                imm12 = (w2 >> 10) & 0xFFF
                v = tgt_page + imm12
                if 0x1003C2D70 <= v <= 0x1003C2E80:
                    blob_hits.append((TEXT + off4, v))
                break
for a, v in blob_hits:
    print(f"  {a:#x} -> {v:#x} {read_cstr(v, 60)!r}")
if blob_hits:
    for a, v in blob_hits[:3]:
        annotate(a - 0x40, a + 0x30, f"blob ref {a:#x}", mark_addrs=(a,))

# ---------- 3. _use_hactivation caller contexts ----------
USE = [0x10000605C, 0x1003002E4, 0x10030101C, 0x100303090,
       0x10030C560, 0x10032E434, 0x1003323C4, 0x10033B730]
for c in USE:
    cs = find_start(c)
    print(f"\n### _use_hactivation caller {c:#x} in func {cs and hex(cs)}")
    if cs:
        annotate(cs, cs + 0x50, f"func {cs:#x} head")
        annotate(c - 0x30, c + 0x20, f"around {c:#x}", mark_addrs=(c,))
        up = bl_callers(cs)
        print(f"  BL callers of func: {[hex(x) for x in up]}")
        for u in up[:4]:
            us = find_start(u)
            print(f"    {u:#x} in {us and hex(us)}")
