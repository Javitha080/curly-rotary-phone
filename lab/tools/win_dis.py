"""Annotated disasm windows for FactoryActivation option flow:
A: func 0x1002e55c0 around reader 0x1002e598c
B: reader 0x1002fcd1c enclosing func
C: handle_activate 0x1002fce30 around 0x1002fcf10 / 0x1002fd164 / 0x1002fd194 / 0x1002fdac8"""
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

def find_start(anchor, maxback=0x9000):
    for back in range(0, maxback, 4):
        va = anchor - back
        try:
            if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
                return va
        except Exception:
            return None
    return None

def annotate(start, end, title, mark_addrs=()):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    o = m.vm_to_off(start)
    regs = {}
    for ins in md.disasm(data[o:o + (end - start)], start):
        ann = ""
        p = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp":
            try:
                regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
            b_ = regs.get(p[1])
            if isinstance(b_, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v_
                    s = read_cstr(v_, 90)
                    if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; str {s!r}"
                    else:
                        pv = dec(qword(v_))
                        if pv:
                            s2 = read_cstr(pv, 90)
                            if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                                ann = f"  ; cfstr {s2!r}"
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = None
        elif ins.mnemonic in ("ldr", "ldur", "ldrb"):
            try:
                rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
                if rest.startswith("[") and rest.endswith("]"):
                    inner = rest[1:-1]
                    if ", #" in inner:
                        b, is_ = inner.split(", #")
                        immv = int(is_, 16) if is_.startswith("0x") else int(is_)
                    else:
                        b, immv = inner.strip(), 0
                    bv = regs.get(b)
                    if isinstance(bv, int):
                        tgt = bv + immv
                        try:
                            if ins.mnemonic == "ldrb":
                                regs[p[0]] = data[m.vm_to_off(tgt)]
                                ann = f"  ; byte={regs[p[0]]}"
                            else:
                                raw = qword(tgt)
                                pv = dec(raw)
                                if pv:
                                    s2 = read_cstr(pv, 90)
                                    if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                                        ann = f"  ; = {s2!r}"
                                        regs[p[0]] = pv
                                    else:
                                        # maybe selector name via objc
                                        regs[p[0]] = None
                                        ann = f"  ; ptr {pv:#x}"
                                else:
                                    regs[p[0]] = None
                                    ann = f"  ; static {tgt:#x} = {raw:#x}"
                        except Exception:
                            regs[p[0]] = None
                    else:
                        regs[p[0]] = None
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "mov" and len(p) == 2:
            if p[1].startswith("#"):
                try:
                    regs[p[0]] = int(p[1][1:], 0)
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = regs.get(p[1])
        elif ins.mnemonic in ("b", "bl") and ins.op_str.startswith("#"):
            nm = stub(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        mark = " <<<" if ins.address in mark_addrs else ""
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")

# A: FactoryActivation option reader
A_MARK = 0x1002e598c
A_START = find_start(A_MARK) or (A_MARK - 0x400)
annotate(max(A_START, A_MARK - 0x180), A_MARK + 0x280,
         f"FactoryActivation(opt) consumer func {A_START and hex(A_START)}", mark_addrs=(A_MARK,))

# B: reader 0x1002fcd1c
B_MARK = 0x1002fcd1c
B_START = find_start(B_MARK)
annotate(max(B_START or B_MARK - 0x100, B_MARK - 0x100), B_MARK + 0x300,
         f"FactoryActivated slot reader func {B_START and hex(B_START)}", mark_addrs=(B_MARK,))

# C: handle_activate option reads + record write
C_START = 0x1002fce30
C_MARKS = (0x1002fcf10, 0x1002fd164, 0x1002fd194, 0x1002fdac8)
annotate(C_START, C_START + 0x120, "handle_activate head", mark_addrs=())
annotate(0x1002fcf00 - 0x60, 0x1002fd1e0, "handle_activate options", mark_addrs=C_MARKS)
annotate(0x1002fdaa0, 0x1002fde80, "handle_activate factory-record region", mark_addrs=C_MARKS)
