"""Static gates for the FactoryActivated flip (mobileactivationd 24B156).

A: call-A exact condition       window 0x1002fd228..0x1002fd2a8
B: ALL branch sources (any mnemonic) to the w27 entry labels:
   {0x1002fd348, 0x1002fd354, 0x1002fd364, 0x1002fd458, 0x1002fd45c, 0x1002fd498}
C: handle_activate prologue (arg regs) 0x1002fce30..0x1002fce98
   + UseFactoryCertificates read/dict build 0x1002fd100..0x1002fd1f8
D: _verify_ucrt (0x1002da638): extent, every w25/x25 immediate/cset/csel
   write + ret sites with context  -> what returns 2 vs 1
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def qword(va):
    try:
        return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception:
        return 0

def dec(v):
    if (v >> 62) & 1:
        return None
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=120):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def resolve_slot(va):
    pv = dec(qword(va))
    if not pv:
        return None
    best = None
    for i in range(4):
        s = read_cstr(dec(qword(pv + i * 8)) or 0, 90)
        if s and len(s) >= 2 and (best is None or len(s) > len(best)):
            best = s
    return best

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

def window(start, end, title):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    o_ = m.vm_to_off(start)
    regs = {}
    for ins in md.disasm(data[o_:o_ + (end - start)], start):
        p_ = [x.strip() for x in ins.op_str.split(",")]
        ann = ""
        if ins.mnemonic == "adrp":
            try:
                regs[p_[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs[p_[0]] = None
        elif ins.mnemonic == "add" and len(p_) >= 3 and p_[0] == p_[1] and ins.op_str.split(", ")[2].startswith("#"):
            b_ = regs.get(p_[1])
            if isinstance(b_, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p_[0]] = v_
                    if 0x1003D1000 <= v_ < 0x1003D2000:
                        nm = resolve_slot(v_)
                        if nm:
                            ann = f"  ; slot '{nm}'"
                    else:
                        s = read_cstr(v_, 80)
                        if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; str {s!r}"
                except Exception:
                    regs[p_[0]] = None
            else:
                regs[p_[0]] = None
        elif ins.mnemonic in ("ldr", "ldur") and "[" in ins.op_str:
            try:
                rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
                inner = rest[1:-1] if rest.startswith("[") else ""
                if ", #" in inner:
                    b, is_ = inner.split(", #")
                    immv = int(is_, 16) if is_.startswith("0x") else int(is_)
                else:
                    b, immv = inner.strip().rstrip("]"), 0
                bv = regs.get(b.strip())
                if isinstance(bv, int):
                    tgt = bv + immv
                    if 0x1003D1000 <= tgt < 0x1003D2000:
                        nm = resolve_slot(tgt)
                        if nm:
                            ann = f"  ; slot '{nm}'"
                    pv = dec(qword(tgt))
                    if pv:
                        s = read_cstr(pv, 80)
                        if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; = {s!r}"
            except Exception:
                pass
        elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            nm = stub(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        mark = ""
        if p_ and p_[0] in ("w27", "w25", "x25"):
            mark = "   ; ***"
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")

window(0x1002fd228, 0x1002fd2a8, "A call-A condition")
window(0x1002fce30, 0x1002fce98, "C1 handle_activate prologue")
window(0x1002fd100, 0x1002fd1f8, "C2 UseFactoryCertificates read + dict build")

# B: branch sources, ALL mnemonics
print("\n=== B branch sources to w27 entry labels ===")
targets = {0x1002fd348, 0x1002fd354, 0x1002fd364, 0x1002fd458, 0x1002fd45c, 0x1002fd498}
START, END = 0x1002fce30, 0x1002fee30
o = m.vm_to_off(START)
insns = list(md.disasm(data[o:o + (END - START)], START))
BR = ("b", "b.eq", "b.ne", "b.hs", "b.hi", "b.lo", "b.ls", "b.ge", "b.gt", "b.le", "b.lt",
      "b.mi", "b.pl", "b.vs", "b.vc", "b.hi", "cbz", "cbnz", "tbz", "tbnz")
for ins in insns:
    if ins.mnemonic in BR and "#" in ins.op_str:
        try:
            tgt = int(ins.op_str.rsplit(",", 1)[-1].strip().lstrip("#"), 16)
        except Exception:
            continue
        if tgt in targets:
            print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}  <- {tgt:#x}")

# D: verify_ucrt
VS = 0x1002da638
o0 = m.vm_to_off(VS)
end = VS + 0x8000
for off in range(4, 0x8000, 4):
    w = struct.unpack_from("<I", data, o0 + off)[0]
    if w in (0xD503245F, 0xD503241F):
        end = VS + off
        break
print(f"\n=== D _verify_ucrt {VS:#x}..{end:#x} (size {end-VS:#x}) ===")
o = m.vm_to_off(VS)
insns = list(md.disasm(data[o:o + (end - VS)], VS))
print("-- w25/x25 writes (imm/cset/csel) + ret context --")
for i, ins in enumerate(insns):
    p_ = [x.strip() for x in ins.op_str.split(",")]
    hit = False
    if ins.mnemonic in ("mov", "movz") and p_ and p_[0] in ("w25", "x25") and len(p_) == 2 and p_[1].startswith("#"):
        hit = True
    if ins.mnemonic in ("cset", "csel") and p_ and p_[0] in ("w25", "x25"):
        hit = True
    if ins.mnemonic in ("ret", "retab"):
        hit = True
    if hit:
        for j in range(max(0, i - 4), i + 1):
            print(f"  {insns[j].address:#x}  {insns[j].mnemonic}\t{insns[j].op_str}")
        print("  ---")
print("-- named calls in verify_ucrt --")
for ins in insns:
    if ins.mnemonic == "bl" and ins.op_str.startswith("#"):
        nm = stub(int(ins.op_str.lstrip("#"), 16))
        if nm and not nm.startswith(("_objc_retain", "_objc_release", "_objc_autorelease", "_objc_msgSend$setObject", "_objc_msgSend$objectForKey")):
            print(f"  {ins.address:#x}  {nm}")
