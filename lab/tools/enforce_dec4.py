"""enforce_dec4: find -[DeviceType ucrt_enforced] implementation via relative
method lists (method_t = {int32 nameRel, int32 typesRel, int32 impRel}).
selector VA = 0x1003c410f. Then dump the impl to see what it reads
(gestalt? ivar? CFPreferences?) and whether it's settable.
Also: find where ___dealwith_activation_block_invoke's block literal is
referenced (who invokes the decide-fatal block) and dump that call site.
"""
import pathlib
import struct

import lief
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
TEXT_VA = 0x100000000
SEL_VA = 0x1003c410f
data = pathlib.Path(BIN).read_bytes()

ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
segments = []
symtab = None
sect = {}
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x19:
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
        segments.append((vmaddr, vmsize, fileoff, filesize))
        segname = data[off + 8:off + 24].split(b"\0")[0].decode("latin1")
        nsects = struct.unpack_from("<I", data, off + 64)[0]
        so = off + 72
        for _s in range(nsects):
            sname = data[so:so + 16].split(b"\0")[0].decode("latin1")
            addr, size = struct.unpack_from("<QQ", data, so + 32)
            sect[f"{segname}.{sname}"] = (addr, size)
            so += 80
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


# (a) relative method list scan in __objc_const
const = sect.get("__DATA.__objc_const") or sect.get("DATA.__objc_const")
print(f"__objc_const: {const}")
impls = []
if const:
    sa, ss = const
    for a in range(sa, sa + ss - 8, 4):
        o = va2off(a)
        if o is None:
            continue
        name_rel = struct.unpack_from("<i", data, o)[0]
        if a + name_rel == SEL_VA:
            types_rel = struct.unpack_from("<i", data, o + 4)[0]
            imp_rel = struct.unpack_from("<i", data, o + 8)[0]
            imp = a + 8 + imp_rel
            lk = lookup(imp)
            print(f"  method_t@{hex(a)} types={hex((a+4+types_rel)&0xFFFFFFFFFFFFFFFF)} "
                  f"imp={hex(imp)} -> {lk[1] if lk else '?'}")
            impls.append(imp)

# also check absolute (old-style) method lists: name ptr == SEL_VA
if const:
    sa, ss = const
    for a in range(sa, sa + ss, 8):
        o = va2off(a)
        if o is None:
            continue
        raw = struct.unpack_from("<Q", data, o)[0]
        if raw == SEL_VA or (raw & 0xFFFFFFFFF) + 0x100000000 == SEL_VA:
            o2 = va2off(a + 16)
            if o2:
                imp = struct.unpack_from("<Q", data, o2)[0]
                if a + 16 in REL:
                    imp = REL[a + 16]
                lk = lookup(imp)
                print(f"  abs method_t@{hex(a)} imp={hex(imp)} -> {lk[1] if lk else '?'}")
                impls.append(imp)

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = True


def dump(start, end, title):
    print(f"\n== {title} 0x{start:x}-0x{end:x} ==")
    pend = {}
    o = start - TEXT_VA
    for insn in md.disasm(data[o:o + (end - start)], start):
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
                    extra = f'  ; SLOT 0x{va:x} = "{slotmap[va]}"'
                elif 0x1003e0000 <= va <= 0x1003fbfff:
                    s2 = cfstr(va)
                    if s2 is not None:
                        extra = f'  ; cfstring 0x{va:x} = "{s2}"'
                pend[dst] = pend[src]
        elif insn.mnemonic == "ldr" and len(insn.operands) >= 2 and insn.operands[1].type == 3:
            try:
                mem = insn.operands[1].mem
                base = insn.reg_name(mem.base)
                if base in pend:
                    va = pend[base] + mem.disp
                    if va in slotmap:
                        extra = f'  ; SLOT 0x{va:x} = "{slotmap[va]}"'
                    elif 0x1003e0000 <= va <= 0x1003fbfff:
                        s2 = cfstr(va)
                        if s2 is not None:
                            extra = f'  ; cfstring 0x{va:x} = "{s2}"'
            except (AttributeError, IndexError):
                pass
        elif insn.mnemonic == "ldr" and len(insn.operands) >= 2:
            # plain ldr w?, [x?, #imm] -> ivar access
            try:
                mem = insn.operands[1].mem
                if insn.operands[1].type == 3:
                    extra = f"  ; [x{mem.base}, #{mem.disp}]" if mem.disp else ""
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
        safe = extra.encode("cp1252", "replace").decode("cp1252")
        print(f"  0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{safe}")


for imp in impls:
    dump(imp, imp + 0xC0, "ucrt_enforced impl")

# (b) who references the block literal invoke fn 0x1002fca04?
# block literals embed invoke ptr; scan data for value 0x1002fca04
print("\n[b] refs to block invoke 0x1002fca04:")
found = []
for a in range(0x1003d0000, 0x1003fb000, 8):
    o = va2off(a)
    if o is None:
        continue
    raw = struct.unpack_from("<Q", data, o)[0]
    imp = raw if 0x100000000 <= raw < 0x100400000 else ((raw & 0xFFFFFFFFF) + 0x100000000 if (raw & 0xFFFFFFFFF) else 0)
    if imp == 0x1002fca04:
        found.append(a)
        print(f"  block literal field @ {hex(a)}")
for a in found:
    lk = lookup(a)
    print(f"    in {lk[1] if lk else 'data'}")
