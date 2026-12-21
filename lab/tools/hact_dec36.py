"""hact_dec36: close the last hactivation unknowns.

1. gap 0x1002ebca0-0x1002ebd38: boot-arg parse + w25 enable (what feeds
   the `cbz w25 -> shouldHactivate=1` at 0x1002ebd28?) - is ANY input
   userspace-writable (CFPrefs/file) or all DT/boot-arg?
2. 0x1002ebd60-0x1002ebed8: remaining kill switches (.hactivateoff,
   DisableHactivation CFPrefs, avp) - confirm all inside internal gate.
3. NSNumber constants at 0x1003f9d90 / 0x1003f9da8 (the combo values).
4. _is_internal_build C function 0x1002eca14 body.

Evidence: lab/logs/hact_dec36.txt
"""
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM, CS_OP_MEM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RANGES = ((0x1002ebca0, 0x1002ebd38), (0x1002ebd60, 0x1002ebed8), (0x1002eca14, 0x1002eca80))
NUMS = (0x1003f9d90, 0x1003f9da8)

data = pathlib.Path(BIN).read_bytes()

ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
segments = []
symtab = None
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x19:
        segname = data[off + 8:off + 24].split(b"\0")[0].decode()
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
        segments.append((segname, vmaddr, vmsize, fileoff, filesize))
    elif cmd == 0x2:
        symtab = struct.unpack_from("<IIII", data, off + 8)
    off += cmdsz


def va2off(va):
    for name, vmaddr, vmsize, fileoff, filesize in segments:
        if vmaddr <= va < vmaddr + filesize:
            return fileoff + (va - vmaddr)
    return None


def cfstr(va):
    o = va2off(va)
    if o is None:
        return None
    isa, flags, ptr, length = struct.unpack_from("<QQQQ", data, o)
    if flags not in (0x7c8, 0x7c0, 0x7d0, 0x7d8):
        return None
    str_va = (ptr & 0xFFFFFFFFF) + 0x100000000
    so = va2off(str_va)
    if so is None:
        return None
    try:
        return data[so:so + min(length, 400)].decode("utf-8")
    except UnicodeDecodeError:
        return None


import lief  # noqa: E402

B = lief.parse(BIN)
REL = {}
for r in B.relocations:
    sname = None
    try:
        if r.symbol is not None:
            sname = str(r.symbol.name)
    except Exception:
        sname = None
    REL[r.address] = (r.target, sname)

slotmap = {}
for slot, (tgt, sname) in REL.items():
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
md.skipdata = True


def annotate(insn, pend):
    extra = ""
    if insn.mnemonic == "adrp":
        for op in insn.operands:
            if op.type == CS_OP_IMM:
                pend[insn.reg_name(insn.operands[0].reg)] = op.imm
    elif insn.mnemonic == "add" and len(insn.operands) >= 3:
        dst = insn.reg_name(insn.operands[0].reg)
        src = insn.reg_name(insn.operands[1].reg)
        if src in pend and insn.operands[2].type == CS_OP_IMM:
            va = pend[src] + insn.operands[2].imm
            if va in slotmap:
                extra = f'  ; SLOT "{slotmap[va]}"'
            elif 0x1003e0000 <= va <= 0x1003fbfff:
                s = cfstr(va)
                if s is not None:
                    extra = f'  ; cfstring "{s}"'
            pend[dst] = va
    elif insn.mnemonic == "ldr" and len(insn.operands) >= 2 and insn.operands[1].type == CS_OP_MEM:
        try:
            mem = insn.operands[1].mem
            base = insn.reg_name(mem.base)
            if base in pend:
                va = pend[base] + mem.disp
                if va in slotmap:
                    extra = f'  ; SLOT "{slotmap[va]}"'
                elif va in REL:
                    extra = f"  ; reloc -> 0x{REL[va][0]:x} {REL[va][1]}"
                elif 0x1003e0000 <= va <= 0x1003fbfff:
                    s = cfstr(va)
                    if s is not None:
                        extra = f'  ; cfstring "{s}"'
        except (AttributeError, IndexError):
            pass
    elif insn.mnemonic in ("bl", "b", "cbz", "cbnz", "tbz", "tbnz", "b.eq", "b.ne"):
        tgt = None
        for op in insn.operands:
            if op.type == CS_OP_IMM:
                tgt = op.imm
        if tgt:
            lk = lookup(tgt)
            if lk:
                extra = f"  ; {lk[1]}" if lk[0] == tgt else f"  ; {lk[1]}+{tgt - lk[0]:x}"
    return extra


print("== NSNumber combo constants ==")
for va in NUMS:
    o = va2off(va)
    isa_raw, v = struct.unpack_from("<QQ", data, o)
    tgt = REL.get(va, (0, None))[0] or 0
    print(f"  0x{va:x}: isa_raw=0x{isa_raw:x} reloc_isa=0x{tgt:x} [+8]=0x{v:x} ({v if v < 0x10000 else ''})")
    # value may itself be at +8 or object may be tagged; try nearby qwords
    for delta in (8, 16):
        q = struct.unpack_from("<Q", data, o + delta)[0]
        print(f"    +{delta}: 0x{q:x} ({q})")

for start, end in RANGES:
    print(f"\n== dump 0x{start:x}-0x{end:x} ==")
    pend = {}
    for insn in md.disasm(data[va2off(start):va2off(end)], start):
        if insn.size == 4:
            extra = annotate(insn, pend)
        else:
            extra = ""
        safe = extra.encode("cp1252", "replace").decode("cp1252")
        print(f"  0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{safe}")
        if insn.mnemonic in ("ret", "retaa") and start == 0x1002eca14:
            break

print("\ndone")
