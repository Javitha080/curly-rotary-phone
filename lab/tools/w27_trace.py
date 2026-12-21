"""Trace w27/x27 assignments inside handle_activate (0x1002fce30..0x1002fe900)
and locate the data_ark_set('ActivationState', ...) call (key slot 0x668).
Also list all data_ark_set/_maLog calls in the range."""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

START, END = 0x1002fce30, 0x1002fe900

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

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

o = m.vm_to_off(START)
insns = list(md.disasm(data[o:o + (END - START)], START))

# track adrp/add for slot names
regs = {}
slot_name = {}
def resolve_slot(va):
    # va in const page -> cfstring decode
    pv = dec(qword(va))
    if not pv:
        return None
    best = None
    for i in range(4):
        s = read_cstr(dec(qword(pv + i * 8)) or 0, 90)
        if s and len(s) >= 2 and (best is None or len(s) > len(best)):
            best = s
    return best

prev = None
for idx, ins in enumerate(insns):
    p = [x.strip() for x in ins.op_str.split(",")]
    ann = ""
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
                if 0x1003D1000 <= v_ < 0x1003D2000:
                    nm = resolve_slot(v_)
                    if nm:
                        slot_name[p[0]] = nm
                        ann = f"  ; slot '{nm}'"
            except Exception:
                regs[p[0]] = None
        else:
            regs[p[0]] = None
    elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
        nm = stub(int(ins.op_str.lstrip("#"), 16))
        if nm:
            ann = f"  ; {nm}"

    # report: writes to w27/x27, uses of w27, data_ark_set, key-slot 0x668 refs, csel with FactoryActivated
    interesting = False
    if ins.mnemonic in ("mov", "movz", "movk", "cset", "csinc", "csel", "orr", "and", "eor") and p and p[0] in ("w27", "x27"):
        interesting = True
    if "w27" in p or "x27" in p:
        if ins.mnemonic in ("cmp", "tbz", "tbnz", "cbz", "cbnz", "csel"):
            interesting = True
    if ins.mnemonic == "bl":
        nm = stub(int(ins.op_str.lstrip("#"), 16)) if ins.op_str.startswith("#") else None
        if nm in ("_data_ark_set", "_data_ark_copy", "_maLog", "_send_activation_record_to_mc",
                  "_is_internal_build", "_deliver_baseband_ticket"):
            interesting = True
    if "0x668" in ins.op_str and ins.mnemonic == "add":
        interesting = True

    if interesting:
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

# find function end (retab) and the section between 0x1002fdfc8 (factory path join)
print("\n--- factory-path join region 0x1002fdf80-0x1002fe120 ---")
o2 = m.vm_to_off(0x1002fdf80)
regs2 = {}
for ins in md.disasm(data[o2:o2 + 0x1a0], 0x1002fdf80):
    p = [x.strip() for x in ins.op_str.split(",")]
    ann = ""
    if ins.mnemonic == "adrp":
        try:
            regs2[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
        except Exception:
            regs2[p[0]] = None
    elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
        b_ = regs2.get(p[1])
        if isinstance(b_, int):
            try:
                imm_s = ins.op_str.split(", ")[2][1:]
                v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                regs2[p[0]] = v_
                if 0x1003D1000 <= v_ < 0x1003D2000:
                    nm = resolve_slot(v_)
                    if nm:
                        ann = f"  ; slot '{nm}'"
                else:
                    s = read_cstr(v_, 80)
                    if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; str {s!r}"
            except Exception:
                regs2[p[0]] = None
        else:
            regs2[p[0]] = None
    elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
        nm = stub(int(ins.op_str.lstrip("#"), 16))
        if nm:
            ann = f"  ; {nm}"
    print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")
