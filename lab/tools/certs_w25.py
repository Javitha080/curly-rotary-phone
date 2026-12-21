"""All writes to w25/x25 in _verify_activation_record_certificates (0x100324014..0x100325068)
with 5-insn context, plus the common exit window 0x100324d70..0x100324ec0."""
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
print("=== writes to w25/x25 ===")
for i, ins in enumerate(insns):
    p_ = [x.strip() for x in ins.op_str.split(",")]
    hit = False
    if ins.mnemonic in ("mov", "movz", "movk") and p_ and p_[0] in ("w25", "x25"):
        hit = True
    if ins.mnemonic in ("cset", "csel", "csinc") and p_ and p_[0] in ("w25", "x25"):
        hit = True
    if ins.mnemonic == "ldr" and p_ and p_[0] in ("w25", "x25"):
        hit = True
    if hit:
        for j in range(max(0, i - 5), i + 1):
            c = insns[j]
            mark = ">>" if j == i else "  "
            ann = ""
            if c.mnemonic == "bl" and c.op_str.startswith("#"):
                nm = stub(int(c.op_str.lstrip("#"), 16))
                if nm:
                    ann = f"  ; {nm}"
            print(f"{mark} {c.address:#x}  {c.mnemonic}\t{c.op_str}{ann}")
        print()

# common exit window
def window(start, end, title):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    o_ = m.vm_to_off(start)
    for ins in md.disasm(data[o_:o_ + (end - start)], start):
        ann = ""
        if ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            nm = stub(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

window(0x100324d70, 0x100324d90, "pre-exit setup")
