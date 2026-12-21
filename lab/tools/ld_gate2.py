"""Gate follow-up: bind behind 0x1000d1ca8 (fn_0x10002a924's compare string),
cfstring values, bl-callers of wrapper 0x100013380 / gate 0x10002a924,
x2 at unresolved type-1 sites, conn-type fn, write-path tail."""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd")
m = M.MachO(str(BIN)); data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v): return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=160):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def cfstr(cva):
    try:
        sva = dec(qword(cva))
        _isa, _fl, ptr, _ln = struct.unpack_from("<QQQQ", data, m.vm_to_off(sva))
        return read_cstr(dec(ptr))
    except Exception:
        return ""

def disasm(start, end, title):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    regs = {}
    off = m.vm_to_off(start)
    for insn in md.disasm(data[off:off + (end - start)], start):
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
                    regs[p[0]] = base + (int(imm, 16) if imm[:2] == "0x" else int(imm))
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
                        if not s and 0x1000D4000 <= addr < 0x1000D5000:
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
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}")

# (1) bind slot behind 0x1000d1ca8
print("=== binds ===")
bs = m.bind_slots
print("type:", type(bs).__name__, "len:", len(bs) if hasattr(bs, "__len__") else "?")
def sva(e):
    if isinstance(e, dict):
        for k in ("va", "addr", "vmaddr", "address"):
            if k in e:
                try: return int(e[k])
                except Exception: pass
    if isinstance(e, (tuple, list)) and e:
        try: return int(e[0])
        except Exception: return None
    if isinstance(e, int): return e
    return None
def sname(e):
    if isinstance(e, dict):
        for k in ("name", "symbol", "import"):
            if k in e: return str(e[k])
    if isinstance(e, (tuple, list)) and len(e) > 1: return str(e[1])
    return None
if isinstance(bs, dict):
    print("sample:", list(bs.items())[:3])
    for k, v in bs.items():
        if isinstance(k, int) and k == 0x1000D1CA8:
            print(f"TARGET: {k:#x} -> {v}")
else:
    if len(bs): print("sample:", bs[0])
    for e in bs:
        v = sva(e)
        if v == 0x1000D1CA8:
            print(f"TARGET {v:#x}: {e} name={sname(e)}")
imps = m.imports
print("imports:", len(imps))
for i in range(515, 525):
    if i < len(imps): print(f"  [{i}] {imps[i]!r}")

# (2) cfstring containers
print("\n=== cfstrings ===")
for c in (0x1000BDBD0, 0x1000BDDF0, 0x1000BDCC8, 0x1000BDCE0, 0x1000BDA00,
          0x1000BD628, 0x1000BDA18, 0x1000BDA28, 0x1000BDA58):
    s = cfstr(c)
    if s: print(f"  {c:#x} -> {s!r}")

# (3) bl callers
def bl_callers(target):
    out = []
    for off in range(0, 0xB6000 - 3, 4):
        w = struct.unpack_from("<I", data, off)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x3FFFFFF
            if imm & 0x2000000: imm -= 0x4000000
            pc = TEXT + off
            if pc + (imm << 2) == target: out.append(pc)
    return out
print("\n=== bl callers ===")
for t in (0x100013380, 0x10002A924, 0x100028840, 0x10002959C, 0x10001E3F8):
    cs = bl_callers(t)
    print(f"  {t:#x}: {len(cs)} {[hex(c) for c in cs[:24]]}")

# (4)-(6) targeted disasm
disasm(0x100002D10, 0x100002D70, "conn-type fn")
disasm(0x100011700, 0x100011740, "type1 site x2=?")
disasm(0x100009A88, 0x100009AC0, "type1 site x2=?")
disasm(0x100013380, 0x1000133E0, "wrapper types1+5")
disasm(0x10001DF5C, 0x10001E040, "set-path tail")

# prologue of handle_set_value: walk back for pacibsp
start = 0x10001D9C0
while start > 0x10001D200:
    if struct.unpack_from("<I", data, m.vm_to_off(start))[0] == 0xD503237F: break
    start -= 4
disasm(start, start + 0x60, "handle_set_value prologue")
# w27 writes in function
print("\n=== w27 writes ===")
for insn in md.disasm(data[m.vm_to_off(start):m.vm_to_off(0x10001E100)], start):
    if "w27" in insn.op_str and insn.mnemonic.startswith(("mov", "eor", "orr", "and")):
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}")
