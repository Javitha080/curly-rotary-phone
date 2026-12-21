"""Find the code that registers SetupDone's attrs: scan for adrp->0x1000bd000
followed by add #0xa18 (key 'SetupDone' at 0x1000bda18) and #0xa00 (domain
0x1000bda00), dump the enclosing region 0x400 bytes either side, and report
every bl to data_ark_set_attr (0x10000eb30 / 0x10000ec48) with its w3 type and
any surrounding cbz/cbnz/tbz (conditionality)."""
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

def bl_target(w, pc):
    if (w & 0xFC000000) == 0x94000000:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000: imm -= 0x4000000
        return pc + (imm << 2)
    return None

# ---- locate add-immediate to 0xa18 / 0xa00 after adrp 0x1000bd000 ----
hits = []
for off in range(0, min(0xC0000, len(data) - 3), 4):
    w = struct.unpack_from("<I", data, off)[0]
    # ADD Xd, Xn, #imm12 (64-bit) 0x91000000
    if (w & 0xFFC00000) == 0x91000000:
        imm12 = (w >> 10) & 0xFFF
        if imm12 in (0xA00, 0xA18):
            # look back for adrp to 0x1000bd000
            for b in range(1, 8):
                wb = struct.unpack_from("<I", data, off - 4 * b)[0]
                if (wb & 0x9F000000) == 0x90000000:
                    rd_b = wb & 0x1F
                    rn = (w >> 5) & 0x1F
                    if rd_b == rn:
                        immlo = (wb >> 29) & 3
                        immhi = (wb >> 5) & 0x7FFFF
                        imm = (immhi << 2) | immlo
                        if imm & (1 << 20): imm -= 1 << 21
                        page = ((TEXT + off - 4 * b) & ~0xFFF) + (imm << 12)
                        if page == 0x1000BD000:
                            hits.append((TEXT + off, imm12))
                            break

print("=== SetupDone domain/key literal loads ===")
for va, imm in hits:
    s = cfstr(0x1000BD000 + imm) or read_cstr(0x1000BD000 + imm)
    print(f"  {va:#x} -> 0x1000bd{imm:03x} = {s!r}")

# enclosing region
if hits:
    lo = min(h[0] for h in hits) - 0x300
    hi = max(h[0] for h in hits) + 0x300
    lo = max(lo, TEXT)
    print(f"\n=== registration region {lo:#x}-{hi:#x} ===")
    regs = {}
    n = 0
    off0 = m.vm_to_off(lo)
    for insn in md.disasm(data[off0:off0 + (hi - lo)], lo):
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
        elif insn.mnemonic == "ldr" and "[" in insn.op_str:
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
        elif insn.mnemonic == "bl":
            try:
                tv = int(insn.op_str.lstrip("#"), 16)
                nm = stub(tv)
                if nm: ann = f"  ; {nm}"
                elif tv in (0x10000EB30, 0x10000EC48):
                    ann = "  ; *** data_ark_set_attr ***"
            except Exception: pass
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}")
        n += 1
        if n >= 400: break
