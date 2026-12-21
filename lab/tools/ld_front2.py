"""handle_set_value FRONT: 0x10001daa4..0x10001dbf0.
Identify the check whose branch at 0x10001daf8 goes to the SetProhibited deny
at 0x10001dc64, and the one at 0x10001dac8 -> 0x10001dc10 ('Invalid
connection.'). Resolve all string refs and has_attr types."""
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
            if s and all(32 <= ord(c) < 127 for c in s): return s
    except Exception: pass
    try:
        sva = dec(qword(cva)); ptr = dec(qword(sva + 16)); ln = qword(sva + 24)
        if 0 < ln < 600:
            s = read_cstr(ptr, int(ln))
            if s and all(32 <= ord(c) < 127 for c in s): return s
    except Exception: pass
    return ""

def stub(va):
    try:
        n = m.stub_name(va)
        if n: return n
    except Exception: pass
    return None

print("=== handle_set_value front 0x10001daa4..0x10001dbf0 ===")
regs = {}
off0 = m.vm_to_off(0x10001DAA4)
for insn in md.disasm(data[off0:off0 + 0x14C], 0x10001DAA4):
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
                    s = cfstr(addr)
                    if not s and 0x1000C0000 <= addr < 0x1000E0000:
                        s = read_cstr(dec(qword(addr)))
                    if s: ann = f"  ; [{addr:#x}] = {s!r}"
        except Exception: pass
    elif insn.mnemonic == "mov" and len(p) >= 2 and p[0] == "w3" and p[1].startswith("#"):
        ann = "  ; w3 = attr type " + p[1]
    elif insn.mnemonic == "bl":
        try:
            tv = int(insn.op_str.lstrip("#"), 16)
            if tv in (0x10000EDF8, 0x10000E240):
                ann = "  ; *** has_attr ***"
            else:
                nm = stub(tv)
                if nm: ann = f"  ; {nm}"
        except Exception: pass
    mark = " <<<<" if insn.mnemonic in ("b", "b.eq", "b.ne", "b.hi", "b.ls", "cbz", "cbnz", "tbz", "tbnz") else ""
    print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}{mark}")
