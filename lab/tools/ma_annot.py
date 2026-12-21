"""Annotated ARM64 disassembler for mobileactivationd.

Resolves objc_msgSend stubs to selectors and adrp+add/ldr address materialization
to cfstring/cstring values. Fixes the classic set-then-invalidate register bug:
destination registers are updated AFTER operand reads.

Usage:
    python lab/tools/ma_annot.py <start_hex> <end_hex> [out.asm]
Defaults to -[DeviceType init] window when no args given.
Evidence:
    lab/disasm/<out.asm>
"""
from __future__ import annotations

import bisect
import struct
import sys
from pathlib import Path

from capstone import CS_ARCH_ARM64, CS_MODE_ARM, Cs
from capstone.arm64 import ARM64_OP_IMM, ARM64_OP_MEM, ARM64_OP_REG

BIN = Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
           r"\usr\libexec\mobileactivationd")
RAW = BIN.read_bytes()

# --- Mach-O segments -------------------------------------------------------
ncmds = struct.unpack_from("<I", RAW, 16)[0]
SEG: list[tuple[str, int, int, int, int]] = []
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


def off2va(fo: int) -> int | None:
    for _n, vm, vs, f, fs in SEG:
        if f <= fo < f + fs:
            return vm + (fo - f)
    return None


# --- symbols ---------------------------------------------------------------
symoff, nsyms, stroff, _ = symtab
SYMS: list[tuple[int, str]] = []
for i in range(nsyms):
    strx, _nt, _ns, _nd, nv = struct.unpack_from("<IBBHQ", RAW, symoff + i * 16)
    if nv == 0:
        continue
    e = RAW.find(b"\x00", stroff + strx)
    SYMS.append((nv, RAW[stroff + strx:e].decode("utf-8", "replace")))
SYMS.sort()
ADDRS = [a for a, _ in SYMS]

STUB = {a: n[len("_objc_msgSend$"):] for a, n in SYMS
        if n.startswith("_objc_msgSend$")}


def nearest(va: int) -> tuple[int, str]:
    i = bisect.bisect_right(ADDRS, va) - 1
    if i >= 0 and ADDRS[i] <= va:
        return SYMS[i]
    return 0, ""


# --- string decoding -------------------------------------------------------
def cstr(va: int, n: int = 160) -> bytes | None:
    off = va2off(va)
    if off is None:
        return None
    e = RAW.find(b"\x00", off)
    return RAW[off:min(e, off + n)]


def cfstr(va: int) -> str | None:
    """Decode a CFString struct in __DATA_CONST (handles chained ptrs)."""
    off = va2off(va)
    if off is None:
        return None
    _isa, _flags, ptr, length = struct.unpack_from("<QQQQ", RAW, off)
    if not (0 < length < 4096):
        return None
    for cand in (ptr, 0x100000000 + (ptr & 0x7FFFFFFFFFF),
                 ptr & 0xFFFFFFFFFF, 0x100000000 + (ptr & 0xFFFFFFFFFF)):
        if 0x100000000 <= cand < 0x100410000:
            po = va2off(cand)
            if po is not None:
                s = RAW[po:po + length]
                if len(s) == length and all(32 <= c < 127 for c in s):
                    return s.decode()
    return None


def resolve(va: int) -> str:
    """Human label for an address: cfstring > cstring > nearby symbol."""
    s = cfstr(va)
    if s is not None:
        return f'cf@"{s}"'
    c = cstr(va, 60)
    if c and all(32 <= x < 127 for x in c) and len(c) >= 2:
        return f'c@"{c.decode()}"'
    sa, sn = nearest(va)
    if sn and va - sa < 0x4000:
        return f"{sn}+{va - sa:#x}"
    return f"{va:#x}"


# --- annotated disassembly -------------------------------------------------
def annotate(start: int, end: int) -> list[str]:
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    md.skipdata = True
    regs: dict[str, int] = {}
    out: list[str] = []
    code = RAW[start - 0x100000000:end - 0x100000000]
    for ins in md.disasm(code, start):
        if ins.mnemonic == ".byte":
            out.append(f"{ins.address:#010x}: .byte")
            continue
        m, ops = ins.mnemonic, ins.operands
        ann = ""
        written: list[str] = []

        # operand reads first
        if m in ("adrp", "adr") and len(ops) == 2 and ops[0].type == ARM64_OP_REG:
            dst = ins.reg_name(ops[0].reg)
            regs[dst] = ops[1].imm
            written.append(dst)
            if m == "adrp":
                ann = f"  ; page {ops[1].imm:#x}"
            else:
                ann = f"  ; {resolve(ops[1].imm)}"
        elif m == "add" and len(ops) == 3 and ops[0].type == ARM64_OP_REG \
                and ops[2].type == ARM64_OP_IMM:
            dst = ins.reg_name(ops[0].reg)
            base = regs.get(ins.reg_name(ops[1].reg))
            if base is not None:
                val = base + ops[2].imm
                regs[dst] = val
                ann = f"  ; {resolve(val)}"
            else:
                regs.pop(dst, None)
            written.append(dst)
        elif m == "mov" and len(ops) == 2 and ops[0].type == ARM64_OP_REG:
            dst = ins.reg_name(ops[0].reg)
            if ops[1].type == ARM64_OP_REG:
                v = regs.get(ins.reg_name(ops[1].reg))
                if v is not None:
                    regs[dst] = v
                else:
                    regs.pop(dst, None)
            elif ops[1].type == ARM64_OP_IMM:
                regs[dst] = ops[1].imm
            else:
                regs.pop(dst, None)
            written.append(dst)
        elif m in ("ldr", "ldrb", "ldrh", "ldrsw") and len(ops) == 2 \
                and ops[0].type == ARM64_OP_REG and ops[1].type == ARM64_OP_MEM:
            dst = ins.reg_name(ops[0].reg)
            mem = ops[1].mem
            addr = None
            if mem.base != 0 and ins.reg_name(mem.base) in regs:
                addr = regs[ins.reg_name(mem.base)] + mem.disp
            elif mem.base == 0:
                addr = mem.disp  # literal load
            if addr is not None:
                so = va2off(addr)
                if so is not None and 0 <= so <= len(RAW) - 8:
                    q = struct.unpack_from("<Q", RAW, so)[0]
                    tgt = q if 0x100000000 <= q < 0x100410000 else None
                    if tgt is None and 0x100000000 <= (0x100000000 + (q & 0x7FFFFFFFFFF)) < 0x100410000:
                        tgt = 0x100000000 + (q & 0x7FFFFFFFFFF)
                    if tgt is not None:
                        ann = f"  ; -> {resolve(tgt)}"
                        if m == "ldr":
                            regs[dst] = tgt
                    elif m == "ldr" and q and 0x100000000 <= q < 0x100410000:
                        regs[dst] = q
            if m == "ldr":
                written.append(dst)
            else:
                regs.pop(dst, None)
        elif m == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 0)
            except ValueError:
                t = None
            if t is not None:
                sel = STUB.get(t)
                if sel:
                    ann = f"  ; objc_msgSend${sel}"
                else:
                    sa, sn = nearest(t)
                    ann = f"  ; {sn}+{t - sa:#x}" if sn else f"  ; {t:#x}"
        elif m in ("str", "strb", "strh") and len(ops) == 2:
            pass  # stores do not change tracked source regs
        else:
            # generic: invalidate any written GPR
            for op in ops:
                if op.type == ARM64_OP_REG and (op.access & 2):
                    regs.pop(ins.reg_name(op.reg), None)

        for r in written:
            regs.pop(r, None) if False else None  # destinations already set above

        sa, sn = nearest(ins.address)
        tag = f"  ; {sn}+{ins.address - sa:#x}" if sn and ins.mnemonic == "bl" else ""
        out.append(f"{ins.address:#010x}: {ins.mnemonic:<8} {ins.op_str}{ann}{tag}")
    return out


def main() -> None:
    start = int(sys.argv[1], 0) if len(sys.argv) > 1 else 0x1002EB6C8
    end = int(sys.argv[2], 0) if len(sys.argv) > 2 else 0x1002EBF80
    outp = Path(sys.argv[3]) if len(sys.argv) > 3 else Path(
        r"lab\disasm\devicetype_init_ann.asm")
    lines = annotate(start, end)
    outp.write_text("\n".join(lines), encoding="utf-8")
    print(f"wrote {len(lines)} insns -> {outp}")


if __name__ == "__main__":
    main()
