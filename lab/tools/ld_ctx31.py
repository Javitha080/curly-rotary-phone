"""(1) ObjC class name at 0x1000d4950 (the per-request ctx class from
        dispatcher `objc_alloc_init` @0x100026ddc).
    (2) [x25,#0x50] writers: dispatcher tail 0x100026ddc..0x100027090 and
        handler body 0x100027090..0x100027414 (filtered: x25 refs, #0x50
        stores, function prologues, bl stubs).
    (3) extend the decision block: 0x10001de70..0x10001ded8 (the has_attr(4)
        result -> MAE call -> orr w27 tail).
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

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

def disasm(start, end):
    o = m.vm_to_off(start)
    return list(md.disasm(data[o:o + (end - start)], start))

# ---------- (1) class name ----------
print("=== objc class @0x1000d4950 ===")
CLS = 0x1000D4950
isa = qword(CLS)
datafield = qword(CLS + 0x20)
print(f"  isa={isa:#x}  data(raw)={datafield:#x}")
for cand in (dec(datafield), datafield & ~7, datafield & ~3):
    try:
        ro = cand
        # name at ro+0x18 (LP64 class_ro_t), also try +0x10/+0x20
        for noff in (0x18, 0x10, 0x20, 0x28):
            try:
                np = dec(qword(ro + noff))
                s = read_cstr(np, 80)
                if s and all(32 <= ord(c) < 127 for c in s) and len(s) > 1:
                    print(f"  ro={ro:#x} name@+{noff:#x} -> {s!r}")
            except Exception:
                pass
    except Exception:
        pass

# ---------- (2) x25 / #0x50 stores ----------
def filt_dump(start, end, title):
    print(f"\n=== {title} {start:#x}-{end:#x} (filtered) ===")
    insns = disasm(start, end)
    regs = {}
    for i, insn in enumerate(insns):
        ops = insn.op_str
        dst = ops.split(",")[0].strip()
        show = False
        if dst == "x25":
            show = True
        if insn.mnemonic in ("str", "stur", "stp", "strb", "strh") and "[x25" in ops:
            show = True
        if insn.mnemonic in ("str", "stur", "stp") and "#0x50]" in ops:
            show = True
        if insn.mnemonic in ("pacibsp",):
            show = True
        if show:
            ann = ""
            if insn.mnemonic == "bl":
                nm = stub(int(insn.op_str.lstrip("#"), 16))
                if nm:
                    ann = f"  ; {nm}"
            print(f"  {insn.address:#x}  {insn.mnemonic}\t{ops}{ann}")

filt_dump(0x100026DDC, 0x100027090, "dispatcher tail (alloc->handler)")
filt_dump(0x100027090, 0x100027414, "handler front (to set_value call)")

# ---------- (3) decision-block tail ----------
print("\n=== decision block tail 0x10001de70-0x10001ded8 ===")
for insn in disasm(0x10001DE70, 0x10001DED8):
    ann = ""
    p = insn.op_str.split(", ")
    if insn.mnemonic == "bl":
        nm = stub(int(insn.op_str.lstrip("#"), 16))
        if nm:
            ann = f"  ; {nm}"
    mark = " <<<" if insn.mnemonic in ("b", "b.eq", "b.ne", "cbz", "cbnz", "tbz", "tbnz", "ret", "retab") else ""
    print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}{mark}")
