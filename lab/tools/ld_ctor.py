"""Crux: what sets connection type.
  A) ctor fn_0x100002bec .. 0x100002dc0  (how arg2/type lands at [x0,#0x10])
  B) type getter fn_0x100002d10 .. 0x100002d60
  C) accept loop tail 0x100025604..0x1000256c0 (what is passed as ctor args;
     is w21 from 0x100025368 really the type, or is type chosen later?)
  D) every bl to 0x100002bec (all construction sites) with arg sources."""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def _valid(s):
    return bool(s) and all(32 <= ord(c) < 127 for c in s)

def read_cstr(va, limit=300):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def cfstr(cva):
    try:
        ptr = dec(qword(cva + 16)); ln = qword(cva + 24)
        if 0 < ln < 600:
            s = read_cstr(ptr, int(ln))
            if _valid(s): return s
    except Exception: pass
    try:
        sva = dec(qword(cva)); ptr = dec(qword(sva + 16)); ln = qword(sva + 24)
        if 0 < ln < 600:
            s = read_cstr(ptr, int(ln))
            if _valid(s): return s
    except Exception: pass
    return ""

def stub(va):
    try:
        n = m.stub_name(va)
        if n: return n
    except Exception: pass
    try:
        s = m.symbol_at(va)
        if isinstance(s, tuple): return s[0]
        if isinstance(s, str) and s and s != "None": return s
    except Exception: pass
    return None

def bl_callers(target, hi=0xC0000):
    out = []
    for off in range(0, min(hi, len(data) - 3), 4):
        w = struct.unpack_from("<I", data, off)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x3FFFFFF
            if imm & 0x2000000: imm -= 0x4000000
            pc = TEXT + off
            if pc + (imm << 2) == target:
                out.append(pc)
    return out

def disasm(start, end, title, maxn=260):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    regs = {}
    n = 0
    off0 = m.vm_to_off(start)
    for insn in md.disasm(data[off0:off0 + (end - start)], start):
        ann = ""
        p = insn.op_str.split(", ")
        if insn.mnemonic == "adrp":
            try: regs[p[0]] = int(p[1].lstrip("#"), 16)
            except Exception: pass
        elif insn.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and p[2].startswith("#"):
            try:
                base = regs.get(p[1])
                if base is not None:
                    imm = p[2][1:]
                    v = base + (int(imm, 16) if imm[:2] == "0x" else int(imm))
                    regs[p[0]] = v
                    s = cfstr(v) or read_cstr(v)
                    if s: ann = f"  ; {s!r}"
            except Exception: pass
        elif insn.mnemonic in ("ldr", "ldur") and "[" in insn.op_str:
            try:
                dst = p[0]
                mem = insn.op_str[insn.op_str.index("[") + 1:insn.op_str.index("]")]
                if ", #" in mem:
                    rn, is_ = mem.split(", #")
                    base = regs.get(rn)
                    if base is not None:
                        imm = int(is_, 16) if is_[:2] == "0x" else int(is_)
                        addr = base + imm
                        ann = f"  ; [{addr:#x}]"
                        s = cfstr(addr)
                        if not s and 0x1000C0000 <= addr < 0x1000E0000:
                            s = read_cstr(dec(qword(addr)))
                        if s: ann += f" = {s!r}"
                else:
                    base = regs.get(mem.strip())
                    if base is not None:
                        ann = f"  ; [{base:#x}]"
                        s = cfstr(base)
                        if s: ann += f" = {s!r}"
                regs[dst] = None
            except Exception: pass
        elif insn.mnemonic == "bl":
            try:
                tv = int(insn.op_str.lstrip("#"), 16)
                nm = stub(tv)
                if nm: ann = f"  ; {nm}"
            except Exception: pass
        mark = ""
        if insn.mnemonic in ("tbnz", "tbz", "b", "b.eq", "b.ne", "cbz", "cbnz", "ret", "retab"):
            mark = " <<<<"
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}{mark}")
        n += 1
        if n >= maxn: break

disasm(0x100002BEC, 0x100002DC0, "A: conn ctor + type getter", 240)
disasm(0x100025604, 0x1000256C0, "C: accept loop tail (ctor args)", 140)

print("\n=== D: all callers of ctor 0x100002bec ===")
for c in bl_callers(0x100002bec):
    print(f"  {c:#x}")
print("\n=== callers of type getter 0x100002d10 ===")
for c in bl_callers(0x100002d10):
    print(f"  {c:#x}")
