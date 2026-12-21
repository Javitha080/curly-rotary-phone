"""mobileactivationd: data ark storage + ActivationState writers.
1. data_ark_* symbols
2. all refs to kMAActivationStateKey (0x1003d1668) -> set vs copy, enclosing fn
3. MobileActivationDaemon method list (setters/activators)
4. data_ark_copy disasm head -> storage backend (file / CFPrefs / XPC)"""
from __future__ import annotations
import pathlib, struct, sys, re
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
        return s[0] if isinstance(s, tuple) else str(s)
    except Exception:
        return None
def stub(va):
    try:
        n = m.stub_name(va)
        if n: return n
    except Exception:
        pass
    return sym(va)

# 1) data_ark symbols
print("=== data_ark / ark symbols ===")
for s in m.symbols:
    nm = s[0] if isinstance(s, tuple) else str(s)
    if re.search(r"data_ark|_ark\b|Ark", nm):
        addr = s[4] if isinstance(s, tuple) and len(s) > 4 else None
        print(f"  {addr} {nm}" if isinstance(addr, int) else f"  ? {nm}")

# 2) MobileActivationDaemon methods
print("\n=== MobileActivationDaemon methods ===")
meths = []
for s in m.symbols:
    nm = s[0] if isinstance(s, tuple) else str(s)
    if nm.startswith("-[MobileActivationDaemon") or nm.startswith("+[MobileActivationDaemon"):
        addr = s[4] if isinstance(s, tuple) and len(s) > 4 else None
        meths.append((addr, nm))
for a, n in sorted(meths, key=lambda x: str(x[1])):
    print(f"  {a} {n}")

# 3) refs to kMAActivationStateKey 0x1003d1668
KEY = 0x1003D1668
def adrp_page(w, pc):
    if (w & 0x9F000000) != 0x90000000: return None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20): imm -= (1 << 21)
    return (pc & ~0xFFF) + (imm << 12)
refs = []
for off in range(0, 0x3D0000 - 7, 4):
    w = struct.unpack_from("<I", m.data, off)[0]
    if (w & 0xFFC00000) == 0x91000000:
        imm12 = (w >> 10) & 0xFFF
        w2 = struct.unpack_from("<I", m.data, off - 4)[0]
        pg = adrp_page(w2, TEXT + off - 4)
        if pg is not None and pg + imm12 == KEY:
            refs.append(TEXT + off)
print("\n=== refs to kMAActivationStateKey ===")
def fn_start(a):
    p = a
    while p > a - 0x2000:
        if struct.unpack_from("<I", m.data, m.vm_to_off(p))[0] == 0xD503237F:
            return p
        p -= 4
    return None
for r in refs:
    st = fn_start(r)
    print(f"  ref {r:#x} fn {st:#x} {sym(st) if st else ''}")
    # show 3 insns after ref
    n = 0
    regs = {}
    for insn in md.disasm(m.data[m.vm_to_off(r):m.vm_to_off(r) + 0x30], r):
        print(f"      {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}")
        n += 1
        if n >= 4: break

# 4) data_ark_copy head
print("\n=== data_ark_copy head ===")
DAR = None
for s in m.symbols:
    nm = s[0] if isinstance(s, tuple) else str(s)
    if nm == "_data_ark_copy":
        DAR = s[4]
        break
print("data_ark_copy @", hex(DAR) if DAR else None)
if DAR:
    regs = {}
    n = 0
    for insn in md.disasm(m.data[m.vm_to_off(DAR):m.vm_to_off(DAR) + 0x100], DAR):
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
                    s = cfstr(v) or sym(v)
                    if s: ann = f"  ; {s!r}" if not str(s).startswith("_") else f"  ; {s}"
            except Exception: pass
        elif insn.mnemonic == "bl":
            try:
                tv = int(insn.op_str.lstrip("#"), 16)
                nm = stub(tv)
                if nm: ann = f"  ; {nm}"
            except Exception: pass
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}")
        n += 1
        if n >= 40: break
