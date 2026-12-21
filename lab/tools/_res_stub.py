import sys, struct
sys.path.insert(0,"lab/tools")
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_IMM, ARM64_OP_REG
import resolve_import as R

bind = R.parse_bind() or {}
print("LC_DYLD_INFO bind slots:", len(bind))
if not bind:
    bind = R.parse_chained() or {}
    print("chained slots:", len(bind))

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
targets = [0x10034f16c, 0x10034f17c]
for va in targets:
    off = R.va2off(va)
    code = R.RAW[off:off+32]
    regs = {}
    got = None
    for ins in md.disasm(code, va):
        if ins.mnemonic == "adrp":
            regs[ins.reg_name(ins.operands[0].reg)] = ins.operands[1].imm
        elif ins.mnemonic == "ldr" and len(ins.operands)==2 and ins.operands[1].type==ARM64_OP_MEM:
            base = regs.get(ins.reg_name(ins.operands[1].mem.base))
            if base is not None:
                got = base + ins.operands[1].mem.disp
        elif ins.mnemonic in ("braa","br","ret"):
            break
    print(f"\nstub {va:#x} -> GOT {got and hex(got)}")
    if got in bind:
        print("   SYM:", bind[got])
    else:
        near = sorted((k for k in bind if abs(k-got)<0x2000), key=lambda k: abs(k-got))[:3] if got else []
        for k in near: print("   near", hex(k), bind[k])
