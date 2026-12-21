"""All writes to w26/x26 in _verify_activation_record_certificates with 6-insn context."""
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

START, END = 0x100324014, 0x100325068
o = m.vm_to_off(START)
insns = list(md.disasm(data[o:o + (END - START)], START))
print("=== writes to w26/x26 ===")
for i, ins in enumerate(insns):
    p_ = [x.strip() for x in ins.op_str.split(",")]
    hit = False
    if ins.mnemonic in ("mov", "movz", "movk", "orr", "and", "eor", "add", "sub", "lsl", "csel", "cset", "csinc", "ldr", "ldur") and p_ and p_[0] in ("w26", "x26"):
        hit = True
    if hit:
        for j in range(max(0, i - 6), i + 1):
            c = insns[j]
            mark = ">>" if j == i else "  "
            ann = ""
            if c.mnemonic == "bl" and c.op_str.startswith("#"):
                nm = stub(int(c.op_str.lstrip("#"), 16))
                if nm:
                    ann = f"  ; {nm}"
            print(f"{mark} {c.address:#x}  {c.mnemonic}\t{c.op_str}{ann}")
        print()
