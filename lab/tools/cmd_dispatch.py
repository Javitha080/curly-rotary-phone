"""Map the command dispatch inside init_lockdown_server_block_invoke (0x1002e55c0):
every isEqualToString comparison against a command slot -> command name + branch target."""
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

# find func end: scan forward from 0x1002e55c0 for retab (0xd65f03c5) at pacibsp-level
# simpler: disasm a large window (block is big) and report isEqualToString call sites
START, END = 0x1002e55c0, 0x1002e9000
o = m.vm_to_off(START)
insns = list(md.disasm(data[o:o + (END - START)], START))

# find retab -> likely func end (first retab after start at depth... just take first)
func_end = END
for ins in insns:
    if ins.mnemonic == "ret":
        func_end = ins.address + 4
        break
print(f"block approx end: {func_end:#x} (size {func_end-START:#x})")

regs = {}
pending_slot = None
for ins in insns:
    if ins.address > func_end:
        break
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
                if 0x1003D1000 <= v_ < 0x1003D2000:
                    pending_slot = (p[0], v_)
            except Exception:
                regs[p[0]] = None
        else:
            regs[p[0]] = None
    elif ins.mnemonic == "bl" and "isEqualToString" in (ins.op_str or ""):
        # selector via stub name
        pass

# use stub_name approach: bl to isEqualToString stubs; print preceding slot loads
def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

regs = {}
x2_src = None
last_slots = []
for ins in insns:
    if ins.address > func_end:
        break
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
                if 0x1003D1000 <= v_ < 0x1003D2000:
                    nm = resolve_slot(v_)
                    if nm:
                        last_slots.append((ins.address, nm))
            except Exception:
                regs[p[0]] = None
        else:
            regs[p[0]] = None
    elif ins.mnemonic in ("mov", "ldr", "ldur") and p and p[0] == "x2":
        # x2 writer: if ldr x2, [x8] -> resolve x8 as slot; if mov x2, xN -> reg
        if ins.mnemonic == "ldr" and "[x" in ins.op_str:
            base = ins.op_str.split("[")[1].split(",")[0].strip().rstrip("]")
            bv = regs.get(base)
            if isinstance(bv, int) and 0x1003D1000 <= bv < 0x1003D2000:
                nm = resolve_slot(bv)
                x2_src = nm or f"slot@{bv:#x}"
            else:
                x2_src = None
        elif ins.mnemonic == "mov":
            x2_src = f"reg:{p[1]}"
        else:
            x2_src = None
    elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
        nm = stub(int(ins.op_str.lstrip("#"), 16))
        if nm and "isEqualToString" in nm:
            print(f"  {ins.address:#x}  isEqualToString(x2={x2_src})")
        elif nm and nm.startswith("_objc_msgSend$") and any(k in nm.lower() for k in ("create", "handle", "activate", "session", "deactivate", "request", "copy", "store", "delete", "get")):
            print(f"  {ins.address:#x}  call {nm}  (x2={x2_src})")
