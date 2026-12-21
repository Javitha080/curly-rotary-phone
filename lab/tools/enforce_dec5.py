"""enforce_dec5: whole-image scan for method_t name fields pointing at
ucrt_enforced selector (0x1003c410f) - relative (int32) and absolute forms.
Also locate the selref and its code refs (call sites of ucrt_enforced).
Dump found impls.
"""
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
TEXT_VA = 0x100000000
SEL_VA = 0x1003c410f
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


def off2va(o):
    for vmaddr, vmsize, fileoff, filesize in segments:
        if fileoff <= o < fileoff + filesize:
            return vmaddr + (o - fileoff)
    return None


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


# (1) relative method_t scan across whole file
print("[1] relative method_t scan:")
impls = []
for o in range(0, len(data) - 8, 4):
    rel = struct.unpack_from("<i", data, o)[0]
    va = off2va(o)
    if va is None:
        continue
    if va + rel == SEL_VA:
        imp_rel = struct.unpack_from("<i", data, o + 8)[0]
        imp = (va + 8) + imp_rel
        lk = lookup(imp)
        print(f"  field@{hex(va)} imp={hex(imp)} -> {lk[1] if lk else '?'}")
        impls.append(imp)

# (2) absolute pointer scan (8-aligned) across data segments
print("[2] absolute ptr scan:")
for o in range(0, len(data) - 8, 8):
    raw = struct.unpack_from("<Q", data, o)[0]
    if raw == SEL_VA:
        va = off2va(o)
        print(f"  ptr@{hex(va) if va else hex(o)}")
        # could be selref or method_t name; check +16 imp
        o2 = o + 16
        if o2 + 8 <= len(data):
            imp = struct.unpack_from("<Q", data, o2)[0]
            if 0x100000000 <= imp < 0x100400000:
                lk = lookup(imp)
                print(f"    +16 imp={hex(imp)} -> {lk[1] if lk else '?'}")
                impls.append(imp)

# (3) selref refs: find selref (raw == SEL_VA in __DATA.__objc_selrefs 0x1003fd930)
print("[3] selref + code refs:")
selrefs = (0x1003fd930, 0x10c8)
selref_va = None
for a in range(*[selrefs[0], selrefs[0] + selrefs[1]], 8):
    o = va2off(a)
    raw = struct.unpack_from("<Q", data, o)[0]
    if raw == SEL_VA or (raw & 0xFFFFFFFFF) + 0x100000000 == SEL_VA:
        selref_va = a
        print(f"  selref @ {hex(a)}")
if selref_va:
    pend = {}
    for off4 in range(0, 0x3d0000, 4):
        w = struct.unpack_from("<I", data, off4)[0]
        pc = TEXT_VA + off4
        if (w & 0x9F000000) == 0x90000000:
            rd = w & 31
            immlo = (w >> 29) & 3
            immhi = (w >> 5) & 0x7FFFF
            imm = (immhi << 2) | immlo
            if imm & (1 << 20):
                imm -= 1 << 21
            pend[rd] = (pc & ~0xFFF) + (imm << 12)
            continue
        if (w & 0xFFC00000) == 0x91000000:
            rd = w & 31
            rn = (w >> 5) & 31
            if rn in pend:
                imm12 = (w >> 10) & 0xFFF
                sh = (w >> 22) & 1
                va = pend[rn] + (imm12 << (12 if sh else 0))
                if va == selref_va:
                    lk = lookup(pc)
                    print(f"  call site 0x{pc:x} in {lk[1] if lk else '?'}"
                          f"{'' if not lk or lk[0]==pc else '+'+hex(pc-lk[0])}")
                pend[rd] = pend[rn]
            continue
        if (w & 0xFFC00000) == 0xF9400000:
            rn = (w >> 5) & 31
            if rn in pend:
                va = pend[rn] + (((w >> 10) & 0xFFF) * 8)
                if va == selref_va:
                    lk = lookup(pc)
                    print(f"  ldr call site 0x{pc:x} in {lk[1] if lk else '?'}")

# dump impls
import lief  # noqa: E402

B = lief.parse(BIN)
REL = {r.address: r.target for r in B.relocations}
slotmap = {}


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


for slot, tgt in REL.items():
    s = cfstr(tgt)
    if s is not None:
        slotmap[slot] = s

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


for imp in sorted(set(impls)):
    if 0x100000000 <= imp < 0x100400000:
        dump(imp, imp + 0x100, "ucrt_enforced candidate")
