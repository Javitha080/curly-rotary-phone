"""Precise decode of the w27 factory-flag gate in handle_activate.

W1 0x1002fd3c0..0x1002fd4b0  verify#3 return test + cset w27 + retail cbz chain + mov w27,#1
W2 0x1002fdab0..0x1002fdb10  csel state selection (FactoryActivated vs Activated)
W3 0x1002fd280..0x1002fd350  internal+VM path (w27=0)
W4 branch sources to 0x1002fd458 / 0x1002fd464 / 0x1002fd498 / 0x1002fd4a0 / 0x1002fd334
W5 method-name string at 0x1003b8db2 (handle_activate ObjC name -> dispatch wiring)
W6 verify_activation_record first/last insns + all ret sites (return convention)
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
        if p_ and p_[0] == "w27":
            mark = "   ; *** w27"
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")

window(0x1002fd3c0, 0x1002fd4b0, "W1 verify#3 + cset w27 + retail chain")
window(0x1002fdab0, 0x1002fdb10, "W2 csel state selection")
window(0x1002fd280, 0x1002fd350, "W3 internal+VM path")

# W4 branch sources
print("\n=== W4 branch sources to gate labels ===")
START, END = 0x1002fce30, 0x1002fee30
o = m.vm_to_off(START)
insns = list(md.disasm(data[o:o + (END - START)], START))
targets = (0x1002fd458, 0x1002fd464, 0x1002fd498, 0x1002fd4a0, 0x1002fd334, 0x1002fd410, 0x1002fd418)
for ins in insns:
    if ins.mnemonic.startswith("b") and "#" in ins.op_str and ins.mnemonic != "bl":
        try:
            tgt = int(ins.op_str.lstrip("#"), 16)
        except Exception:
            continue
        if tgt in targets:
            print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}  <- {tgt:#x}")

# W5 method name
print(f"\n=== W5 name @0x1003b8db2 = {read_cstr(0x1003b8db2)!r}")
# scan nearby cstrings for other selectors in the same blob
off = m.vm_to_off(0x1003b8db2)
chunk = data[off - 200:off + 400]
parts = chunk.split(b"\x00")
for p in parts:
    if 8 < len(p) < 90 and all(32 <= c < 127 for c in p):
        print(f"    near: {p.decode()}")

# W6 verify_activation_record returns
VS, VE = 0x100324014, 0x100325068
o = m.vm_to_off(VS)
insns = list(md.disasm(data[o:o + (VE - VS)], VS))
print("\n=== W6 verify_activation_record mov/cset w0/x0 + ret sites ===")
for i, ins in enumerate(insns):
    if ins.mnemonic in ("ret", "retab"):
        # show 6 preceding
        for j in range(max(0, i - 6), i + 1):
            print(f"  {insns[j].address:#x}  {insns[j].mnemonic}\t{insns[j].op_str}")
        print("  ---")
    elif ins.mnemonic in ("mov", "movz", "csel", "cset") and ins.op_str.split(",")[0].strip() in ("w0", "x0"):
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}")
