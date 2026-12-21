"""hact_dec19: (1) identify slot 0x1003d1600 string (3rd FactoryActivation slot)
and dump reader func 0x10031c648-0x10031c760.
(2) DeviceType init: find every `strb/str` with base x19 in 0x1002eb6c8-0x1002eba04
    to locate origins of +0xd and +0x20 (the other +0x15 sources).
"""
import pathlib
import struct

import lief
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
TEXT_VA = 0x100000000
data = pathlib.Path(BIN).read_bytes()

ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
segments = []
symtab = None
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x19:
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
        segments.append((vmaddr, vmsize, fileoff, filesize))
    elif cmd == 0x2:
        symtab = struct.unpack_from("<IIII", data, off + 8)
    off += cmdsz


def va2off(va):
    for vmaddr, vmsize, fileoff, filesize in segments:
        if vmaddr <= va < vmaddr + filesize:
            return fileoff + (va - vmaddr)
    return None


def cfstr(va):
    o = va2off(va)
    if o is None:
        return None
    isa, flags, ptr, length = struct.unpack_from("<QQQQ", data, o)
    if flags not in (0x7c8, 0x7c0, 0x7d0):
        return None
    str_va = (ptr & 0xFFFFFFFFF) + 0x100000000
    so = va2off(str_va)
    if so is None:
        return None
    try:
        return data[so:so + min(length, 300)].decode("utf-8")
    except UnicodeDecodeError:
        return None


B = lief.parse(BIN)
REL = {r.address: r.target for r in B.relocations}
slotmap = {}
for slot, tgt in REL.items():
    s = cfstr(tgt)
    if s is not None:
        slotmap[slot] = s

symoff, nsyms, stroff, _ = symtab
syms = []
for i in range(nsyms):
    so, sc, ti, si, d = struct.unpack_from("<IBBHQ", data, symoff + i * 16)
    if d:
        name = data[stroff + so:stroff + so + 200].split(b"\0")[0].decode("latin1")
        syms.append((d, name))
syms.sort()


def lookup(va):
    best = None
    for d, n in syms:
        if d <= va:
            best = (d, n)
        else:
            break
    return best


md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = True


def dump(start, end, title, x19_only=False):
    print(f"\n== {title} 0x{start:x}-0x{end:x} ==")
    pending = {}
    o = start - TEXT_VA
    for insn in md.disasm(data[o:o + (end - start)], start):
        extra = ""
        keep = True
        if insn.mnemonic == "adrp":
            for op in insn.operands:
                if op.type == CS_OP_IMM:
                    pending[insn.reg_name(insn.operands[0].reg)] = op.imm
        elif insn.mnemonic == "add" and len(insn.operands) >= 3:
            dst = insn.reg_name(insn.operands[0].reg)
            src = insn.reg_name(insn.operands[1].reg)
            if src in pending and insn.operands[2].type == CS_OP_IMM:
                va = pending[src] + insn.operands[2].imm
                if va in slotmap:
                    extra = f'  ; SLOT 0x{va:x} = "{slotmap[va]}"'
                elif 0x1003e0000 <= va <= 0x1003fbfff:
                    s = cfstr(va)
                    if s is not None:
                        extra = f'  ; cfstring 0x{va:x} = "{s}"'
                pending[dst] = pending[src]
        elif insn.mnemonic == "ldr" and len(insn.operands) >= 2 and insn.operands[1].type == 3:
            try:
                mem = insn.operands[1].mem
                base = insn.reg_name(mem.base)
                if base in pending:
                    va = pending[base] + mem.disp
                    if va in slotmap:
                        extra = f'  ; SLOT 0x{va:x} = "{slotmap[va]}"'
                    elif 0x1003e0000 <= va <= 0x1003fbfff:
                        s = cfstr(va)
                        if s is not None:
                            extra = f'  ; cfstring 0x{va:x} = "{s}"'
            except (AttributeError, IndexError):
                pass
        elif insn.mnemonic == "bl":
            tgt = None
            for op in insn.operands:
                if op.type == CS_OP_IMM:
                    tgt = op.imm
            if tgt:
                lk = lookup(tgt)
                if lk:
                    extra = f"  ; {lk[1]}" if lk[0] == tgt else f"  ; {lk[1]}+{tgt - lk[0]:x}"
        if x19_only:
            # keep stores/loads touching x19 and control flow around them
            ops = insn.op_str
            keep = ("x19" in ops.split(",")[0] if insn.mnemonic.startswith("str") else
                    insn.mnemonic in ("strb", "strh", "str", "stp") and "x19" in ops or
                    insn.mnemonic.startswith("b") or insn.mnemonic in ("cbz", "cbnz", "tbnz", "tbz"))
            keep = insn.mnemonic in ("strb", "strh", "str", "stp") and "x19" in ops
        if not keep:
            continue
        safe = extra.encode("cp1252", "replace").decode("cp1252")
        print(f"  0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{safe}")


# (1) slot 0x1003d1600 identity
tgt = REL.get(0x1003d1600)
print(f"slot 0x1003d1600 -> target 0x{tgt:x}" if tgt else "slot 0x1003d1600: no relocation")
if tgt:
    s = cfstr(tgt)
    print(f"  cfstring: {s!r}")
    lk = lookup(tgt)
    if lk:
        print(f"  target in sym: {lk[1]}+{tgt - lk[0]:x}")

dump(0x10031c648, 0x10031c780, "reader of slot 0x1003d1600")

# (2) DeviceType init x19 stores (origins of +0xd, +0x20)
dump(0x1002eb6c8, 0x1002eba04, "DeviceType init: x19 stores (pre-DT)", x19_only=True)
