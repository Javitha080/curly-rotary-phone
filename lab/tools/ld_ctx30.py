"""Identify [x19+0x30] in handle_set_value (0x10001daa4):
(1) dispatcher body 0x100026d40..0x100027250: every write to x25 and every
    store through x25 (esp +0x50 = ctx+0x30) -> who builds the ctx, what
    lands at +0x30.
(2) handle_set_value 0x10001daa4..0x10001ec8c: every load from [x19, #0x30]
    (+0x38/+0x40 too) -> 10 insns after, to see what the pointer is passed to.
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

def cfstr(cva):
    try:
        ptr = dec(qword(cva + 16)); ln = qword(cva + 24)
        if 0 < ln < 400:
            s = read_cstr(ptr, int(ln))
            if s and all(32 <= ord(c) < 127 for c in s):
                return s
    except Exception:
        pass
    return ""

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

def disasm_range(start, end):
    off0 = m.vm_to_off(start)
    return list(md.disasm(data[off0:off0 + (end - start)], start))

def annotate(insn, regs):
    ann = ""
    p = insn.op_str.split(", ")
    if insn.mnemonic == "adrp":
        try:
            regs[insn.op_str.split(", ")[0]] = int(p[1].lstrip("#"), 16)
        except Exception:
            pass
    elif insn.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and p[2].startswith("#"):
        base = regs.get(p[1])
        if base is not None:
            try:
                imm = p[2][1:]
                v = base + (int(imm, 16) if imm[:2] == "0x" else int(imm))
                regs[p[0]] = v
                s = cfstr(v) or read_cstr(v)
                if s and all(32 <= ord(c) < 127 for c in s):
                    ann = f"  ; {s!r}"
            except Exception:
                pass
    elif insn.mnemonic == "bl":
        nm = stub(int(insn.op_str.lstrip("#"), 16))
        if nm:
            ann = f"  ; {nm}"
    return ann

# ---------- (1) dispatcher body ----------
print("=== dispatcher body: x25 writes / [x25] stores 0x100026d40-0x100027250 ===")
insns = disasm_range(0x100026D40, 0x100027250)
regs = {}
hits = []
for i, insn in enumerate(insns):
    interesting = False
    ops = insn.op_str
    # write to x25 (destination)
    dst = ops.split(",")[0].strip()
    if dst == "x25" or dst.startswith("x25,"):
        interesting = True
    # store through x25
    if insn.mnemonic in ("str", "stur", "stp", "stxr", "stlxr", "strb", "strh") and "[x25" in ops:
        interesting = True
    if insn.mnemonic in ("str", "stur", "stp") and "#0x50]" in ops:
        interesting = True
    if interesting:
        hits.append(i)

shown = set()
for i in hits:
    lo = max(0, i - 3); hi = min(len(insns), i + 4)
    key = (lo, hi)
    if key in shown:
        continue
    shown.add(key)
    print(f"  --- hit @{insns[i].address:#x} ---")
    for j in range(lo, hi):
        ins = insns[j]
        ann = annotate(ins, regs)
        mark = " <<<" if j == i else ""
        print(f"    {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")

# ---------- (2) handle_set_value field loads ----------
print("\n=== handle_set_value: [x19, #0x30/#0x38/#0x40] loads 0x10001daa4-0x10001ec8c ===")
insns = disasm_range(0x10001DAA4, 0x10001EC8C)
regs = {}
for i, insn in enumerate(insns):
    ops = insn.op_str
    if insn.mnemonic.startswith("ldr") and "[x19, #0x3" in ops and \
       (ops.endswith("#0x30]") or ops.endswith("#0x38]") or ops.endswith("#0x40]")):
        print(f"\n  --- load @{insn.address:#x} {insn.mnemonic} {ops} : ctx+{ops.split('#')[1].rstrip(']')} ---")
        lo = i; hi = min(len(insns), i + 12)
        r2 = dict(regs)
        for j in range(lo, hi):
            ins = insns[j]
            ann = annotate(ins, r2)
            print(f"    {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")
    else:
        annotate(insn, regs)
