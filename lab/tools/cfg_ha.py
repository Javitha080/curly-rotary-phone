"""Compact CFG of handle_activate (0x1002fce30..next pacibsp):
branches with resolved intra-function targets, named calls, slot refs,
w27 writes, data_ark_set calls. Also resolve slot 0x1003d1a70."""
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

print("slot 0x1003d1a70 =", resolve_slot(0x1003d1a70))

START = 0x1002fce30
# find end: next pacibsp
o0 = m.vm_to_off(START)
end = START + 0x2000
for off in range(4, 0x2000, 4):
    w = struct.unpack_from("<I", data, o0 + off)[0]
    if w in (0xD503245F, 0xD503241F):
        end = START + off
        break
print(f"handle_activate: {START:#x}..{end:#x} (size {end-START:#x})")

o = m.vm_to_off(START)
insns = list(md.disasm(data[o:o + (end - START)], START))
regs = {}
for i, ins in enumerate(insns):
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

    line = None
    if ins.mnemonic == "bl" and ins.op_str.startswith("#"):
        nm = stub(int(ins.op_str.lstrip("#"), 16))
        if nm and not nm.startswith(("_objc_retain", "_objc_release", "_objc_autorelease")):
            line = f"  {ins.address:#x}  bl\t{nm}{ann}"
    elif ins.mnemonic.startswith("b") and "#" in ins.op_str and ins.mnemonic != "bl":
        try:
            tgt = int(ins.op_str.lstrip("#"), 16)
            if START <= tgt < end:
                line = f"  {ins.address:#x}  {ins.mnemonic}\t{tgt:#x}"
            else:
                line = None  # external branch: skip unless conditional w/ meaning
                if ins.mnemonic in ("b.eq", "b.ne", "b.lo", "b.hi", "cbz", "cbnz", "tbz", "tbnz"):
                    line = f"  {ins.address:#x}  {ins.mnemonic}\t{tgt:#x} (out)"
        except Exception:
            pass
    elif ins.mnemonic in ("cbz", "cbnz", "tbz", "tbnz") and "#" in ins.op_str:
        try:
            tgt = int(ins.op_str.rsplit(",", 1)[-1].strip().lstrip("#"), 16)
            mark = "" if START <= tgt < end else " (out)"
            line = f"  {ins.address:#x}  {ins.mnemonic}\t{tgt:#x}{mark}"
        except Exception:
            pass
    elif ann and "slot" in ann:
        line = f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}"
    elif ins.mnemonic in ("mov", "movz") and p_ and p_[0] == "w27" and len(p_) == 2 and p_[1].startswith("#"):
        line = f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}   ; *** w27"
    elif ins.mnemonic == "cset" and p_ and p_[0] == "w27":
        line = f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}   ; *** w27"
    if line:
        print(line)
