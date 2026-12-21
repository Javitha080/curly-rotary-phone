"""Disasm mobileactivationd getActivationStateWithCompletionBlock: with
symbol/cfstring/stub annotation."""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

MD = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
TEXT = 0x100000000
m = M.MachO(str(MD))
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def qword(va):
    return struct.unpack_from("<Q", m.data, m.vm_to_off(va))[0]
def dec(v): return (v & 0xFFFFFFFF) | TEXT
def read_cstr(va, limit=140):
    try:
        off = m.vm_to_off(va)
        end = m.data.index(b"\x00", off)
        return m.data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""
def cfstr(cva):
    try:
        sva = dec(qword(cva))
        _a, _b, ptr, _c = struct.unpack_from("<QQQQ", m.data, m.vm_to_off(sva))
        return read_cstr(dec(ptr))
    except Exception:
        return ""
def sym(va):
    try:
        s = m.symbol_at(va)
        if isinstance(s, tuple): return s[0]
        return str(s)
    except Exception:
        return None
def stub(va):
    try:
        n = m.stub_name(va)
        if n: return n
    except Exception:
        pass
    return sym(va)

def disasm(start, end, title):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    regs = {}
    for insn in md.disasm(m.data[m.vm_to_off(start):m.vm_to_off(end)], start):
        ann = ""
        p = insn.op_str.split(", ")
        if insn.mnemonic == "adrp":
            try: regs[p[0]] = int(p[1].lstrip("#"), 16)
            except Exception: pass
        elif insn.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and p[2].startswith("#"):
            try:
                b = regs.get(p[1])
                if b is not None:
                    im = p[2][1:]
                    v = b + (int(im, 16) if im[:2] == "0x" else int(im))
                    regs[p[0]] = v
                    s = sym(v) or cfstr(v)
                    if s: ann = f"  ; -> {s!r}" if not str(s).startswith("_") else f"  ; -> {s}"
            except Exception: pass
        elif insn.mnemonic in ("ldr", "ldur") and "[" in insn.op_str:
            try:
                dst = p[0]
                mem = insn.op_str[insn.op_str.index("[") + 1:insn.op_str.index("]")]
                if ", #" in mem:
                    rn, is_ = mem.split(", #")
                    b = regs.get(rn)
                    if b is not None:
                        im = int(is_, 16) if is_[:2] == "0x" else int(is_)
                        a2 = b + im
                        ann = f"  ; [{a2:#x}]"
                        s = cfstr(a2) or sym(a2)
                        if s: ann += f" = {s!r}" if not str(s).startswith("_") else f" = {s}"
                else:
                    b = regs.get(mem.strip())
                    if b is not None:
                        ann = f"  ; [{b:#x}]"
                        s = cfstr(b)
                        if s: ann += f" = {s!r}"
                regs[dst] = None
            except Exception: pass
        elif insn.mnemonic == "bl":
            try:
                tv = int(insn.op_str.lstrip("#"), 16)
                nm = stub(tv) or sym(tv)
                if nm: ann = f"  ; {nm}"
            except Exception: pass
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}")

START = 0x10032A24C
disasm(START, START + 0x1C0, "getActivationStateWithCompletionBlock:")
