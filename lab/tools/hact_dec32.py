"""hact_dec32: resolve the should_hactivation singleton + dump its IMP.

_use_hactivation = [[cls @0x1003fec38] sharedInstance].should_hactivate.
Resolve class name (exact symbol or ObjC class_ro parse), find the
should_hactivate method IMP (relative or absolute method lists), dump it.

Evidence: lab/logs/hact_dec32.txt
"""
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM, CS_OP_MEM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
CLASS_VA = 0x1003fec38
SEL = "should_hactivate"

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

TEXT = next(s for s in segments if s[0] == "__TEXT")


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
    elif insn.mnemonic in ("bl", "b"):
        tgt = None
        for op in insn.operands:
            if op.type == CS_OP_IMM:
                tgt = op.imm
        if tgt:
            lk = lookup(tgt)
            if lk:
                extra = f"  ; {lk[1]}" if lk[0] == tgt else f"  ; {lk[1]}+{tgt - lk[0]:x}"
    return extra


def dump(start, end, title, marks=()):
    print(f"\n== {title} 0x{start:x}-0x{end:x} ==")
    pend = {}
    for insn in md.disasm(data[va2off(start):va2off(end)], start):
        if insn.size == 4:
            extra = annotate(insn, pend)
        else:
            extra = ""
        safe = extra.encode("cp1252", "replace").decode("cp1252")
        mark = " <<<" if insn.address in marks else ""
        print(f"  0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{safe}{mark}")
        if insn.mnemonic in ("ret", "retaa") and insn.address > start + 8:
            break


# ---- class name ------------------------------------------------------
print(f"== class @0x{CLASS_VA:x} ==")
exact = [n for d, n in syms if d == CLASS_VA]
print(f"exact symbol: {exact}")
print(f"nearest: {lookup(CLASS_VA)}")

co = va2off(CLASS_VA)
if co:
    isa, super_, cache_bf, bits = struct.unpack_from("<QQQQ", data, co)
    print(f"isa=0x{isa:x} super=0x{super_:x} bits=0x{bits:x}")
    ro = bits & ~0x7
    roo = va2off(ro)
    if roo:
        flags, instStart, instSize, reserved = struct.unpack_from("<IIII", data, roo)
        ivar_ptr, name_ptr, meth_ptr = struct.unpack_from("<QQQ", data, roo + 16)
        no = va2off(name_ptr)
        cls_name = data[no:no + 100].split(b"\0")[0].decode("latin1") if no else "?"
        print(f"class_ro @0x{ro:x}: name={cls_name!r} methods=0x{meth_ptr:x} ivars=0x{ivar_ptr:x}")

        # method list
        mo = va2off(meth_ptr)
        if mo:
            entsize, count = struct.unpack_from("<II", data, mo)
            rel = bool(entsize & 0x80000000)
            entsize &= 0x7FFFFFFF
            print(f"method_list: count={count} entsize={entsize} relative={rel}")
            for i in range(count):
                e = mo + 8 + i * entsize
                if rel:
                    name_off, types_off, imp_off = struct.unpack_from("<iii", data, e)
                    sel_va = (e + 0) + name_off
                    imp_va = (e + 8) + imp_off
                else:
                    name_p, types_p, imp_p = struct.unpack_from("<QQQ", data, e)
                    sel_va = name_p
                    imp_va = imp_p
                so2 = va2off(sel_va)
                sel = data[so2:so2 + 80].split(b"\0")[0].decode("latin1") if so2 else "?"
                if sel == SEL or "hactivate" in sel.lower():
                    print(f"  [{i}] sel={sel!r} imp=0x{imp_va:x} ({lookup(imp_va)})")
                    if sel == SEL:
                        dump(imp_va, imp_va + 0x300, f"IMP {cls_name} {sel}")

# fallback: scan selrefs for the selector then find method via class dump already done
print("done")
