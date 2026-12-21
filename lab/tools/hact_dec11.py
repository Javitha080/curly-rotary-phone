"""hact_dec11: resolve getBoolAnswer: implementation + DeviceType init call-site
selectors. Reads symtab of mobileactivationd, disassembles the internal-build
fallback region (0x1002ebc40-0x1002ebca0) of -[DeviceType init]."""
import struct, sys
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_REG, CS_OP_IMM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
TEXT_VA, TEXT_OFF, TEXT_SZ = 0x100000000, 0, 3997696

data = open(BIN, "rb").read()

# --- parse mach-o 64 header + load commands (find LC_SYMTAB) ---
ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
symoff = nsyms = stroff = strsize = None
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x2:  # LC_SYMTAB
        symoff, nsyms, stroff, strsize = struct.unpack_from("<IIII", data, off + 8)
    off += cmdsz

syms = []
for i in range(nsyms):
    so, sc, ti, si, d = struct.unpack_from("<IBBHQ", data, symoff + i * 16)
    name = data[stroff + so:stroff + so + 200].split(b"\0")[0].decode("latin1")
    syms.append((d, name))

print("== symtab hits: getBoolAnswer / hactivate / should_hactivate / DeviceType ==")
for d, name in syms:
    l = name.lower()
    if any(k in l for k in ("getboolanswer", "hactivate", "device type", "devicetype")):
        print(f"  0x{d:x}  {name}")

# --- build sorted (va -> name) for lookup ---
syms.sort()
def lookup(va):
    best = None
    for d, n in syms:
        if d <= va:
            best = (d, n)
        else:
            break
    return best

# --- disassemble init fallback region ---
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = True

def disasm(start, end, label):
    print(f"\n== {label} 0x{start:x}-0x{end:x} ==")
    o = start - TEXT_VA
    for insn in md.disasm(data[o:o + (end - start)], start):
        extra = ""
        if insn.mnemonic == "bl":
            tgt = None
            for op in insn.operands:
                if op.type == CS_OP_IMM:
                    tgt = op.imm
            if tgt:
                lk = lookup(tgt)
                if lk:
                    extra = f"  ; {lk[1]}+{tgt - lk[0]:x}" if lk[0] != tgt else f"  ; {lk[1]}"
                else:
                    # maybe plt stub: check symtab exact
                    extra = f"  ; 0x{tgt:x}"
        elif insn.mnemonic in ("adrp", "adr") or "0x100" in insn.op_str:
            extra = ""
        print(f"  0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{extra}")

disasm(0x1002ebc40, 0x1002ebca0, "init: internal-build getBoolAnswer fallback")
disasm(0x1002ebd20, 0x1002ebd60, "init: suffix kill-switch")
