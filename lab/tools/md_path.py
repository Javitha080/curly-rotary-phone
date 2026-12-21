"""1) copy_data_ark_directory_path -> the ark file location.
2) refs to the 4 state constants (0x1003d1340/48/50/58) -> writers."""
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
def read_cstr(va, limit=200):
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

def disasm(start, end, title, maxn=70):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    regs = {}
    n = 0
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
                    s = cfstr(v) or sym(v)
                    if s: ann = f"  ; {s!r}" if not str(s).startswith("_") else f"  ; {s}"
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
                regs[dst] = None
            except Exception: pass
        elif insn.mnemonic == "bl":
            try:
                tv = int(insn.op_str.lstrip("#"), 16)
                nm = stub(tv)
                if nm: ann = f"  ; {nm}"
            except Exception: pass
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}")
        n += 1
        if n >= maxn: break

# 1) ark path
disasm(0x1003126DC, 0x1003126DC + 0x120, "copy_data_ark_directory_path")

# 2) refs to state constants
CONSTS = {0x1003D1340: "Unactivated", 0x1003D1348: "Activated",
          0x1003D1350: "FactoryActivated", 0x1003D1358: "Unavailable"}
def adrp_page(w, pc):
    if (w & 0x9F000000) != 0x90000000: return None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20): imm -= (1 << 21)
    return (pc & ~0xFFF) + (imm << 12)
def fn_start(a):
    p = a
    while p > a - 0x3000:
        if struct.unpack_from("<I", m.data, m.vm_to_off(p))[0] == 0xD503237F:
            return p
        p -= 4
    return None

print("\n=== refs to state constants ===")
for off in range(0, 0x3D0000 - 7, 4):
    w = struct.unpack_from("<I", m.data, off)[0]
    if (w & 0xFFC00000) == 0x91000000:
        imm12 = (w >> 10) & 0xFFF
        w2 = struct.unpack_from("<I", m.data, off - 4)[0]
        pg = adrp_page(w2, TEXT + off - 4)
        if pg is None: continue
        tgt = pg + imm12
        if tgt in CONSTS:
            pc = TEXT + off
            st = fn_start(pc)
            print(f"  {pc:#x} -> {CONSTS[tgt]}  fn {st:#x} {sym(st) if st else ''}")
