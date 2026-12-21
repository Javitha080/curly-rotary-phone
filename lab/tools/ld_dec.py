"""Re-decode the SET decision block 0x10001dd30..0x10001deb0 with exact
semantics: for every data_ark_has_attr / _data_ark_has_attr_nolock call print
(x1,x2,w3) i.e. domain/key/type; track w27 (allow flag) and x25 (warning)
through every csel/cset/eor/tbnz; resolve the target of 0x10001de94 tbnz w27
explicitly. Also dump 0x10001de94..0x10001df60 (deny vs allow tails)."""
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

HAS_ATTR = (0x10000E240, 0x10000EDF8)   # _data_ark_has_attr_nolock, data_ark_has_attr

def disasm(start, end, title, maxn=320):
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
        elif insn.mnemonic == "mov" and p[0] in ("w3", "x1", "x2") and p[-1].startswith("#"):
            regs[p[0]] = p[-1]
        elif insn.mnemonic == "bl":
            try:
                tv = int(insn.op_str.lstrip("#"), 16)
                if tv in HAS_ATTR:
                    ty = regs.get("w3", "?")
                    ann = f"  ; *** has_attr(type={ty}) ***"
                else:
                    nm = stub(tv)
                    if nm: ann = f"  ; {nm}"
            except Exception: pass
        mark = ""
        if insn.mnemonic in ("tbnz", "tbz", "b", "b.eq", "b.ne", "cbz", "cbnz"):
            mark = " <<<<"
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}{mark}")
        n += 1
        if n >= maxn: break

disasm(0x10001DD30, 0x10001DEB0, "SET decision block", 260)
disasm(0x10001DEB0, 0x10001DF60, "deny/allow tails", 140)
