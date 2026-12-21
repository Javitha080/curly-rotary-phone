"""mobileactivationd symbols: filter activation/state names; find pointer
slots to the 'FactoryActivated'/'Unactivated' cstrings and their code refs."""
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
def read_cstr(va, limit=120):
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

# 1) symbols
print("=== symbols (filtered) ===")
syms = m.symbols
print("total:", len(syms))
def show(pat):
    import re
    r = re.compile(pat, re.I)
    n = 0
    for s in syms:
        nm = s.get("name") if isinstance(s, dict) else str(s)
        if nm and r.search(nm):
            addr = s.get("addr") if isinstance(s, dict) else None
            print(f"  {addr:#x} {nm}" if isinstance(addr, int) else f"  ? {nm}")
            n += 1
            if n > 60:
                print("  ...")
                break
for p in (r"factory", r"activationstate", r"getactivationstate", r"setactivationstate"):
    print(f"-- {p}")
    show(p)

# 2) pointer slots to FactoryActivated / Unactivated cstrings
print("\n=== ptr slots ===")
cstrs = {"FactoryActivated": 0x1003BD38F, "Unactivated": 0x1003BD379}
slots = {k: [] for k in cstrs}
# scan __DATA_CONST fileoff 0x3D0000..0x3FC000 (vm 0x1003D0000..0x1003FC000)
for off in range(0x3D0000, 0x3FC000, 8):
    v = struct.unpack_from("<Q", m.data, off)[0]
    d = dec(v)
    for k, t in cstrs.items():
        if d == t:
            slots[k].append(0x1003D0000 + (off - 0x3D0000))
for k, v in slots.items():
    print(f"  {k}: {[hex(x) for x in v]}")

# also: maybe code refs cstring directly via adrp+add (offset within page)
def adrp_page(w, pc):
    if (w & 0x9F000000) != 0x90000000: return None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20): imm -= (1 << 21)
    return (pc & ~0xFFF) + (imm << 12)

# 3) code refs to slots and to cstrings directly
targets = []
for k, v in slots.items():
    targets += v
targets += list(cstrs.values())
refs = []
for off in range(0, 0x3D0000 - 7, 4):
    w = struct.unpack_from("<I", m.data, off)[0]
    if (w & 0xFFC00000) == 0x91000000:
        imm12 = (w >> 10) & 0xFFF
        w2 = struct.unpack_from("<I", m.data, off - 4)[0]
        pg = adrp_page(w2, TEXT + off - 4)
        if pg is None: continue
        if pg + imm12 in targets:
            refs.append(TEXT + off)
print("\n=== code refs ===")
print([hex(r) for r in refs[:40]])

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
                    regs[p[0]] = b + (int(im, 16) if im[:2] == "0x" else int(im))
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
                        s = cfstr(a2)
                        if s: ann += f" = {s!r}"
                else:
                    b = regs.get(mem.strip())
                    if b is not None:
                        ann = f"  ; [{b:#x}]"
                        s = cfstr(b)
                        if s: ann += f" = {s!r}"
                regs[dst] = None
            except Exception: pass
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}")

# disasm each ref's enclosing function (walk back to pacibsp) - first 6
def fn_start(a):
    p = a
    while p > a - 0x1800:
        if struct.unpack_from("<I", m.data, m.vm_to_off(p))[0] == 0xD503237F:
            return p
        p -= 4
    return None

seen = set()
for r in refs[:8]:
    st = fn_start(r)
    if st and st not in seen:
        seen.add(st)
        # symbol at st
        nm = None
        try:
            nm = m.symbol_at(st)
        except Exception:
            pass
        print(f"\nref {r:#x} fn {st:#x} sym={nm}")
        disasm(st, min(st + 0x150, r + 0x60), "fn")
