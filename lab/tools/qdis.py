"""Fast plain ARM64 disassembler with adrp/add string resolution for mobileactivationd."""
from __future__ import annotations

import struct
import sys
from pathlib import Path

from capstone import CS_ARCH_ARM64, CS_MODE_ARM, Cs
from capstone.arm64 import ARM64_OP_IMM, ARM64_OP_REG

BIN = Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
           r"\usr\libexec\mobileactivationd")
RAW = BIN.read_bytes()

ncmds = struct.unpack_from("<I", RAW, 16)[0]
SEG = []
symtab = None
o = 32
for _ in range(ncmds):
    cmd, sz = struct.unpack_from("<II", RAW, o)
    if cmd == 2:
        symtab = struct.unpack_from("<IIII", RAW, o + 8)
    if cmd == 0x19:
        nm = RAW[o + 8:o + 24].split(b"\x00")[0].decode()
        vm, vs, fo, fs = struct.unpack_from("<QQQQ", RAW, o + 24)
        SEG.append((nm, vm, vs, fo, fs))
    o += sz


def va2off(va: int) -> int | None:
    for _n, vm, vs, fo, fs in SEG:
        if vm <= va < vm + vs and va - vm < fs:
            return fo + (va - vm)
    return None


def read_cstr(va: int, maxlen: int = 200) -> str | None:
    fo = va2off(va)
    if fo is None:
        return None
    end = RAW.find(b"\x00", fo, fo + maxlen)
    if end < 0:
        return None
    b = RAW[fo:end]
    try:
        s = b.decode("utf-8")
    except UnicodeDecodeError:
        return None
    if len(s) < 2 or any(ord(c) < 0x20 or ord(c) > 0x7e for c in s):
        return None
    return s


def sym_at(va: int) -> str | None:
    if not symtab:
        return None
    symoff, nsyms, stroff, _ = symtab
    # nlist_64: n_strx(4) n_type(1) n_sect(1) n_desc(2) n_value(8)
    for i in range(nsyms):
        nsx, nty, nsec, ndsc, nval = struct.unpack_from("<IBBHQ", RAW, symoff + 16 * i)
        if nval == va:
            end = RAW.find(b"\x00", stroff + nsx)
            return RAW[stroff + nsx:end].decode("utf-8", "replace")
    return None


md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = True


def main() -> int:
    start = int(sys.argv[1], 16)
    end = int(sys.argv[2], 16)
    fo = va2off(start)
    if fo is None:
        print("bad va")
        return 2
    regs: dict[int, int] = {}
    pc = start
    for insn in md.disasm(RAW[fo:va2off(end) if va2off(end) else fo + (end - start)], start):
        text = f"0x{insn.address:x}: {insn.mnemonic:<8} {insn.op_str}"
        ann = []
        ops = insn.operands
        m = insn.mnemonic
        if m == "adrp" and len(ops) == 2 and ops[0].type == ARM64_OP_REG and ops[1].type == ARM64_OP_IMM:
            regs[ops[0].reg] = ops[1].imm
        elif m in ("add", "ldr", "str") and len(ops) >= 2 and ops[0].type == ARM64_OP_REG:
            base = ops[1]
            if base.type == 3 and base.mem.base in regs:
                va = regs[base.mem.base] + base.mem.disp
                regs[ops[0].reg] = va
                if m == "add":
                    s = read_cstr(va)
                    if s:
                        ann.append(f'c@"{s}"')
                    else:
                        sym = sym_at(va)
                        if sym:
                            ann.append(sym)
                else:
                    sym = sym_at(va)
                    if sym:
                        ann.append(sym)
            elif m == "add" and base.type == ARM64_OP_REG and base.reg in regs and len(ops) == 3 and ops[2].type == ARM64_OP_IMM:
                va = regs[base.reg] + ops[2].imm
                regs[ops[0].reg] = va
                s = read_cstr(va)
                if s:
                    ann.append(f'c@"{s}"')
                else:
                    sym = sym_at(va)
                    if sym:
                        ann.append(sym)
        elif m == "bl" and ops and ops[0].type == ARM64_OP_IMM:
            sym = sym_at(ops[0].imm)
            if sym:
                ann.append("-> " + sym)
        if ann:
            text += "  ; " + "; ".join(ann)
        print(text)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
