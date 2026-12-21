"""A: bind ordinals #400..#415 — correct chained-fixups header field order.
B: epilogues of _verify_activation_record_certificates (0x100324014..0x100325068):
   every ret/retab with 14-insn context + all immediate writes to w0/x0/w19/x19."""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

def read_cstr(va, limit=100):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

# --- A: header: ver, starts_off, imports_off, symbols_off, imports_count ---
ncmds = struct.unpack_from("<I", data, 16)[0]
p = 32
dataoff = None
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from("<II", data, p)
    if cmd == 0x80000034:
        dataoff = struct.unpack_from("<I", data, p + 8)[0]
        break
    p += cmdsize
print("=== bind ordinals 400..415 ===")
if dataoff is not None:
    ver, starts_off, imports_off, symbols_off, imports_count, imports_fmt, symbols_fmt = struct.unpack_from("<IIIIIII", data, dataoff)
    sym_pool = dataoff + symbols_off
    imp_base = dataoff + imports_off
    def sym_name(idx):
        v = struct.unpack_from("<I", data, imp_base + idx * 4)[0]
        name_off = (v >> 9) & 0x7FFF
        b = data[sym_pool + name_off: sym_pool + name_off + 250]
        end = b.find(b"\x00")
        return b[:end].decode("utf-8", "replace")
    for i in range(400, 416):
        try:
            print(f"  #{i}: {sym_name(i)}")
        except Exception as e:
            print(f"  #{i}: ERR {e}")

# --- B: epilogues ---
START, END = 0x100324014, 0x100325068
o = m.vm_to_off(START)
insns = list(md.disasm(data[o:o + (END - START)], START))
print("\n=== ret/retab sites with 14-insn context ===")
for i, ins in enumerate(insns):
    if ins.mnemonic == "ret":
        for j in range(max(0, i - 14), i + 1):
            c = insns[j]
            mark = ">>" if j == i else "  "
            ann = ""
            if c.mnemonic == "bl" and c.op_str.startswith("#"):
                nm = stub(int(c.op_str.lstrip("#"), 16))
                if nm:
                    ann = f"  ; {nm}"
            print(f"{mark} {c.address:#x}  {c.mnemonic}\t{c.op_str}{ann}")
        print()

print("=== immediate writes to w0/x0/w19/x19 (imm>=1) ===")
for i, ins in enumerate(insns):
    p_ = [x.strip() for x in ins.op_str.split(",")]
    if ins.mnemonic in ("mov", "movz") and p_ and p_[0] in ("w0", "x0", "w19", "x19") and len(p_) == 2 and p_[1].startswith("#"):
        try:
            v = int(p_[1].lstrip("#"))
        except Exception:
            continue
        if v >= 1:
            print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}")
    if ins.mnemonic in ("cset", "csel") and p_ and p_[0] in ("w0", "x0", "w19", "x19"):
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}")
