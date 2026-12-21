"""Branches targeting the common-exit region 0x100324d90..0x100324eb8,
plus the retail spine window 0x1003244b0..0x100324700 annotated."""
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

def read_cstr(va, limit=100):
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

START, END = 0x100324014, 0x100325068
o = m.vm_to_off(START)
insns = list(md.disasm(data[o:o + (END - START)], START))

EXIT_LO, EXIT_HI = 0x100324d90, 0x100324eb8
print("=== branches into common exit 0x100324d90..0x100324eb8 ===")
for ins in insns:
    if ins.mnemonic.startswith("b") and "#" in ins.op_str:
        try:
            tgt = int(ins.op_str.lstrip("#"), 16)
        except Exception:
            continue
        if EXIT_LO <= tgt <= EXIT_HI:
            # print the 6 insns before for context
            idx = next(i for i, x in enumerate(insns) if x.address == ins.address)
            ctx = insns[max(0, idx - 6):idx + 1]
            print(f"  -- from {ins.address:#x}:")
            for c in ctx:
                mark = ">>" if c.address == ins.address else "  "
                ann = ""
                if c.mnemonic == "bl" and c.op_str.startswith("#"):
                    nm = stub(int(c.op_str.lstrip("#"), 16))
                    if nm:
                        ann = f"  ; {nm}"
                print(f"{mark} {c.address:#x}  {c.mnemonic}\t{c.op_str}{ann}")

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
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

window(0x1003244b0, 0x100324620, "retail spine part 1")
