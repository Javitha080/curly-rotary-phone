"""Trace the finegrained dict source at both call sites + resolve cfstrings.

1. disasm handle_set_value 0x10001dcd0..0x10001de10 (around finegrained call
   0x10001dd74): where does x2 (entitlements dict) come from?
2. disasm handle_remove_value 0x10001ee30..0x10001eeb0 (type check at
   0x10001ee70 + dict x21 origin + call 0x10001eea8)
3. resolve cfstrings: 0x1000cd140,160,180,1a0,1c0,240,260 and 0x1000cb8e0
4. find who computes the 'domain/key' composite string passed as x4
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


def read_cstr(va, limit=200):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""


def _valid(s):
    return bool(s) and all(32 <= ord(c) < 127 for c in s)


def cfstr(cva):
    # struct-first: {isa, flags, ptr, len} at cva itself
    try:
        ptr = dec(qword(cva + 16))
        ln = qword(cva + 24)
        if 0 < ln < 600:
            s = read_cstr(ptr, int(ln))
            if _valid(s):
                return s
    except Exception:
        pass
    # slot semantics: cva holds a pointer to the struct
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


def disasm(start, end, title, maxn=150):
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
                    if not s:
                        try:
                            s = read_cstr(dec(qword(v + 16)))
                        except Exception:
                            s = ""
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


print("=== resolved cfstrings ===")
for v in (0x1000CD140, 0x1000CD160, 0x1000CD180, 0x1000CD1A0, 0x1000CD1C0,
          0x1000CD240, 0x1000CD260, 0x1000CB8E0, 0x1000CD1E0, 0x1000CD200,
          0x1000CD220, 0x1000CAFA0, 0x1000CB080, 0x1000CBD80):
    print(f"  {v:#x} = {cfstr(v)!r}")

disasm(0x10001DC90, 0x10001DE00, "set: finegrained call context (dict origin)", 220)
disasm(0x10001EE30, 0x10001EEB0, "remove: type check + dict origin", 100)
