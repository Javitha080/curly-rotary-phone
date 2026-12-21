"""Dump MAD dispatcher 0x1002e55c0..0x1002e6544 annotated with symbols
from LC_SYMTAB, so bl targets are readable. Also dump the second error site's
function (0x1002ed268).
"""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
data = open(BIN, "rb").read()
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

# --- parse LC_SYMTAB (cmd 0x2)
ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
sym_va = {}
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from("<II", data, off)
    if cmd == 0x2:  # LC_SYMTAB
        symoff, nsyms, stroff, strsize = struct.unpack_from("<IIII", data, off + 8)
        strs = data[stroff:stroff + strsize]
        for i in range(nsyms):
            so, type_, sect, desc, val = struct.unpack_from("<IBBHQ", data, symoff + i * 16)
            if val:
                end = strs.index(b"\x00", so)
                name = strs[so:end].decode("utf-8", "replace")
                sym_va.setdefault(val, name)
    off += cmdsize
print(f"symbols: {len(sym_va)}")

def annotate(va, ins, op_str):
    # resolve bl/b targets
    if ins.mnemonic in ("bl", "b") and op_str.startswith("#"):
        try:
            t = int(op_str[1:], 16)
        except ValueError:
            return f"{ins.mnemonic}\t{op_str}"
        nm = sym_va.get(t)
        return f"{ins.mnemonic}\t{op_str}" + (f"  ; {nm}" if nm else "")
    return f"{ins.mnemonic}\t{op_str}"

def dump(start, end, label):
    lines = [f"=== {label} {start:#x}-{end:#x} ==="]
    code = data[start - 0x100000000:end - 0x100000000]
    for ins in md.disasm(code, start):
        mark = ""
        if ins.address == 0x1002e6404:
            mark = "   <<<< UNKNOWN-CMD FALLBACK"
        lines.append(f"  {ins.address:#x}: {annotate(ins.address, ins, ins.op_str)}{mark}")
    return lines

out = []
out += dump(0x1002e55c0, 0x1002e6548, "dispatcher")
out.append("")
out += dump(0x1002ed268, 0x1002ed900, "error-site-2-fn")

p = r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\dispatcher_annot.txt"
open(p, "w", encoding="utf-8").write("\n".join(out))
print("wrote", p, len(out), "lines")
