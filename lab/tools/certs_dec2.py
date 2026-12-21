"""A: bind ordinal names #400..#415 — reuse imports_fix.py's proven parser.
B: capstone scan of _verify_activation_record_certificates (0x100324014..0x100325068)
   for ALL writes to w19/x19 with 4-insn context.
C: head window 0x100324014..0x100324300 with slot annotations (option keys read)."""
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

# --- A: bind ordinals via imports_fix logic ---
# find LC_DYLD_CHAINED_FIXUPS data_off/data_size
ncmds = struct.unpack_from("<I", data, 16)[0]
p = 32
fix = None
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from("<II", data, p)
    if cmd == 0x80000034:
        fix = (struct.unpack_from("<I", data, p + 8)[0],
               struct.unpack_from("<I", data, p + 12)[0])
        break
    p += cmdsize
print("=== bind ordinals 400..415 ===")
if fix:
    # imports at data_off+imports_off, stride 4, name pool at data_off+symbols_off
    # From summary: (symbols_off - imports_off) == imports_count*4, sym_pool = file offset
    data_off, data_size = fix
    # dyld_chained_fixups_header: imports_off@8 imports_count@12 symbols_off@16 (relative to fixups start)
    imports_off = struct.unpack_from("<I", data, data_off + 8)[0] + data_off
    imports_count = struct.unpack_from("<I", data, data_off + 12)[0]
    symbols_off = struct.unpack_from("<I", data, data_off + 16)[0] + data_off
    def sym_name(idx):
        e = imports_off + idx * 4
        v = struct.unpack_from("<I", data, e)[0]
        name_off = (v >> 9) & 0x7FFF
        fo = symbols_off + name_off
        end = data.index(b"\x00", fo)
        return data[fo:end].decode("utf-8", "replace")
    for i in range(400, 416):
        try:
            print(f"  #{i}: {sym_name(i)}")
        except Exception as e:
            print(f"  #{i}: ERR {e}")

# --- B: capstone w19/x19 writes with context ---
START, END = 0x100324014, 0x100325068
o = m.vm_to_off(START)
insns = list(md.disasm(data[o:o + (END - START)], START))
print("\n=== verify_certificates: writes to w19/x19 (with 4-insn context) ===")
for i, ins in enumerate(insns):
    p_ = [x.strip() for x in ins.op_str.split(",")]
    is_write = False
    if ins.mnemonic in ("mov", "movz", "movk") and p_ and p_[0] in ("w19", "x19"):
        is_write = True
    if ins.mnemonic in ("cset", "csel", "csinc", "csetm") and p_ and p_[0] in ("w19", "x19"):
        is_write = True
    if ins.mnemonic in ("orr", "and", "eor", "add", "sub", "lsl", "lsr", "uxtb", "uxth") and p_ and p_[0] in ("w19", "x19"):
        is_write = True
    if ins.mnemonic == "ldr" and p_ and p_[0] in ("w19", "x19"):
        is_write = True
    if is_write:
        for j in range(max(0, i - 4), i + 1):
            c = insns[j]
            mark = ">>" if j == i else "  "
            ann = ""
            if c.mnemonic == "bl" and c.op_str.startswith("#"):
                nm = stub(int(c.op_str.lstrip("#"), 16))
                if nm:
                    ann = f"  ; {nm}"
            print(f"{mark} {c.address:#x}  {c.mnemonic}\t{c.op_str}{ann}")
        print()

# --- C: head window with slot names ---
print("=== head window 0x100324014..0x100324300 (option keys) ===")
o2 = m.vm_to_off(0x100324014)
regs = {}
for ins in md.disasm(data[o2:o2 + (0x100324300 - 0x100324014)], 0x100324014):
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
            except Exception:
                regs[p_[0]] = None
        else:
            regs[p_[0]] = None
    elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
        nm = stub(int(ins.op_str.lstrip("#"), 16))
        if nm:
            ann = f"  ; {nm}"
    print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")
