"""(a) fn_0x1000033a8 -- what dispatcher pulls from session[+0x38];
(b) callers of dispatcher fn 0x100027078 -> session object origin;
(c) stores to [x?, #0x48] and [x?, #0x50] (entitlements field population)."""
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


def read_cstr(va, limit=200):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""


def cfstr(cva):
    try:
        ptr = dec(qword(cva + 16))
        ln = qword(cva + 24)
        if 0 < ln < 600:
            s = read_cstr(ptr, int(ln))
            if _valid(s):
                return s
    except Exception:
        pass
    try:
        sva = dec(qword(cva))
        ptr = dec(qword(sva + 16))
        ln = qword(sva + 24)
        if 0 < ln < 600:
            s = read_cstr(ptr, int(ln))
            if _valid(s):
                return s
    except Exception:
        pass
    return ""


def sym(va):
    try:
        s = m.symbol_at(va)
        if isinstance(s, tuple):
            return s[0]
        if isinstance(s, str) and s and s != "None":
            return s
    except Exception:
        pass
    return None


def stub(va):
    try:
        n = m.stub_name(va)
        if n:
            return n
    except Exception:
        pass
    return sym(va)


def disasm(start, end, title, maxn=200):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    regs = {}
    n = 0
    off0 = m.vm_to_off(start)
    for insn in md.disasm(data[off0:off0 + (end - start)], start):
        ann = ""
        p = insn.op_str.split(", ")
        if insn.mnemonic == "adrp":
            try:
                regs[p[0]] = int(p[1].lstrip("#"), 16)
            except Exception:
                pass
        elif insn.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and p[2].startswith("#"):
            try:
                base = regs.get(p[1])
                if base is not None:
                    imm = p[2][1:]
                    v = base + (int(imm, 16) if imm[:2] == "0x" else int(imm))
                    regs[p[0]] = v
                    s = cfstr(v) or read_cstr(v)
                    if s:
                        ann = f"  ; {s!r}"
            except Exception:
                pass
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
                        if not s and 0x1000C0000 <= addr < 0x1000D6000:
                            s = read_cstr(dec(qword(addr)))
                        if s:
                            ann += f" = {s!r}"
                else:
                    base = regs.get(mem.strip())
                    if base is not None:
                        ann = f"  ; [{base:#x}]"
                        s = cfstr(base)
                        if s:
                            ann += f" = {s!r}"
                regs[dst] = None
            except Exception:
                pass
        elif insn.mnemonic == "bl":
            try:
                tv = int(insn.op_str.lstrip("#"), 16)
                nm = stub(tv)
                if nm:
                    ann = f"  ; {nm}"
            except Exception:
                pass
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}")
        n += 1
        if n >= maxn:
            break


def fn_start(a, span=0x4000):
    p = a
    while p > a - span:
        try:
            if struct.unpack_from("<I", data, m.vm_to_off(p))[0] == 0xD503237F:
                return p
        except Exception:
            return None
        p -= 4
    return None


def bl_callers(target, hi=0xC0000):
    out = []
    for off in range(0, min(hi, len(data) - 3), 4):
        w = struct.unpack_from("<I", data, off)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x3FFFFFF
            if imm & 0x2000000:
                imm -= 0x4000000
            pc = TEXT + off
            if pc + (imm << 2) == target:
                out.append(pc)
    return out


disasm(0x1000033A8, 0x1000034A0, "fn_0x1000033a8 (session[+0x38] accessor?)", 90)

print("\n=== callers of dispatcher 0x100027078 ===")
for c in bl_callers(0x100027078):
    st = fn_start(c)
    print(f"  {c:#x} fn={st:#x} {sym(st) if st else ''}")

# stores to +0x48 / +0x50 (32/64-bit, scaled)
print("\n=== str to [x?, #0x48] ===")
hits48 = []
hits50 = []
for off in range(0, min(0xC0000, len(data) - 4), 4):
    w = struct.unpack_from("<I", data, off)[0]
    if (w & 0xFFC00000) in (0xB9000000, 0xF9000000):
        imm12 = (w >> 10) & 0xFFF
        rn = (w >> 5) & 0x1F
        rt = w & 0x1F
        is32 = (w & 0xFFC00000) == 0xB9000000
        byte_off = imm12 * (4 if is32 else 8)
        if rn != 31 and rt != 31:
            if byte_off == 0x48:
                hits48.append((TEXT + off, "w" if is32 else "x", rn))
            elif byte_off == 0x50:
                hits50.append((TEXT + off, "w" if is32 else "x", rn))
print(f"+0x48: {len(hits48)} hits; +0x50: {len(hits50)} hits")
for pc, w, rn in hits48[:40]:
    st = fn_start(pc, 0x2000)
    print(f"  48: {pc:#x} str {w}{rn} fn={st:#x} {sym(st) if st else ''}")
print()
for pc, w, rn in hits50[:40]:
    st = fn_start(pc, 0x2000)
    print(f"  50: {pc:#x} str {w}{rn} fn={st:#x} {sym(st) if st else ''}")
