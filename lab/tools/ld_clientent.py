"""Where the 'client entitlement plist' comes from + conn type enum.

1. fn_0x10001085c -- returns the entitlements dict (set: called on x26)
2. fn_0x1000108d4 -- called on x21 (set) / x21 (remove); compared vs 'lockdown_query'
3. fn_0x100002d10 -- conn-type accessor body; then who WRITES [conn+0x10]
   (scan for `str w?, [x?, #0x10]` near connection constructors; find the enum)
4. handle_set_value prologue: origin of x21/x26 (client object fields)
"""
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


def disasm(start, end, title, maxn=140):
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


# identify the two helpers
for t in (0x10001085C, 0x1000108D4, 0x100002D10):
    st = fn_start(t)
    print(f"{t:#x} fn_start={st:#x} sym={sym(t)}")

disasm(0x10001085C, 0x100010900, "fn_0x10001085c (entitlement plist?)", 60)
disasm(0x1000108D4, 0x100010960, "fn_0x1000108d4", 60)
disasm(0x100002D10, 0x100002D40, "fn_0x100002d10 conn-type", 30)

# who writes [reg, #0x10] as a word (str w) in setup code? scan __text
print("\n=== str w, [x?, #0x10] sites (candidate conn-type stores) ===")
off = 0
hits = []
while off < min(0xC0000, len(data) - 4):
    w = struct.unpack_from("<I", data, off)[0]
    # STR (imm, unsigned offset) 64-bit: 1111100100 imm12 Rn Rt ; word (32-bit): 1011100100
    if (w & 0xFFC00000) in (0xB9000000, 0xF9000000):  # str w/x, [xn, #imm*4/8]
        imm12 = (w >> 10) & 0xFFF
        rn = (w >> 5) & 0x1F
        rt = w & 0x1F
        is32 = (w & 0xFFC00000) == 0xB9000000
        scale = 4 if is32 else 8
        byte_off = imm12 * scale
        if byte_off == 0x10 and rn != 31 and rt != 31:
            hits.append((TEXT + off, "w" if is32 else "x", rn))
    off += 4
print(f"{len(hits)} hits; showing those inside likely conn-setup fns (first 60):")
for pc, w, rn in hits[:60]:
    st = fn_start(pc, 0x2000)
    print(f"  {pc:#x} str {w}{rn}, [..., #0x10] fn={st:#x} {sym(st) if st else ''}")

# handle_set_value prologue: x21 / x26 origin
disasm(0x10001D4EC, 0x10001D5A0, "handle_set_value prologue", 90)
