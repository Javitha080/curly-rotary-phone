"""hact_dec33: (a) resolve gate predicate imports via dyld_chained_fixups
(ordinals 0x14d/0x14e from GOT 0x1003faed0/0xed8), (b) find
DeviceType should_hactivate IMP via relative method-list scan, dump it.

Evidence: lab/logs/hact_dec33.txt
"""
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM, CS_OP_MEM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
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

# ---- (a) chained fixups imports -------------------------------------
print("== (a) chained fixups ==")
try:
    fx = B.dyld_chained_fixups
    print("type:", type(fx))
    print("attrs:", [a for a in dir(fx) if not a.startswith("_")])
    for attr in ("imports", "symbols", "entries"):
        seq = getattr(fx, attr, None)
        if seq is None:
            continue
        try:
            items = list(seq)
        except TypeError:
            continue
        print(f"{attr}: {len(items)} items; first attrs: {[a for a in dir(items[0]) if not a.startswith('_')] if items else None}")
        for i in (0x14D, 0x14E):
            if i < len(items):
                it = items[i]
                sym = getattr(it, "symbol", None)
                print(f"  [{i}] {getattr(sym, 'name', sym)} addr={getattr(it, 'address', '?')}")
        break
except Exception as e:
    print("err:", e)

# ---- (b) relative method list scan for should_hactivate -------------
print("\n== (b) should_hactivation IMP ==")
sel_va = None
p = 0
needle = SEL.encode() + b"\0"
while True:
    p = data.find(needle, p)
    if p < 0:
        break
    for name, vmaddr, vmsize, fileoff, filesize in segments:
        if fileoff <= p < fileoff + filesize:
            print(f"  sel cstring @file 0x{p:x} -> VA 0x{vmaddr + (p - fileoff):x} ({name})")
            if sel_va is None:
                sel_va = vmaddr + (p - fileoff)
            break
    p += 1

if sel_va:
    # relative method lists: int32 name offset relative to field address
    hits = []
    for name, vmaddr, vmsize, fileoff, filesize in segments:
        if name not in ("__DATA_CONST", "__DATA", "__AUTH_CONST"):
            continue
        o = fileoff
        end = fileoff + filesize
        while o + 12 <= end:
            name_off = struct.unpack_from("<i", data, o)[0]
            if name_off != 0 and vmaddr + (o - fileoff) + name_off == sel_va:
                types_off = struct.unpack_from("<i", data, o + 4)[0]
                imp_off = struct.unpack_from("<i", data, o + 8)[0]
                field_va = vmaddr + (o - fileoff)
                imp_va = field_va + 8 + imp_off
                hits.append((field_va, imp_va))
            o += 4
    print(f"  relative method hits: {[(hex(a), hex(b)) for a, b in hits]}")

    # absolute fallback: qword == sel_va (may be fixup-encoded; try masked)
    if not hits:
        pat = struct.pack("<Q", sel_va)
        p = 0
        while True:
            p = data.find(pat, p)
            if p < 0:
                break
            print(f"  absolute sel ptr at file 0x{p:x}")
            p += 8

    if hits:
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

        import re  # noqa: E402

        # minimal annotate: cfstrings via REL-less scan (adrp/add + cfstr)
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

        for field_va, imp_va in hits:
            lk = lookup(imp_va)
            print(f"\n== IMP 0x{imp_va:x} ({lk}) ==")
            pend = {}
            for insn in md.disasm(data[va2off(imp_va):va2off(imp_va) + 0x400], imp_va):
                extra = ""
                if insn.size == 4:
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
                    elif insn.mnemonic == "ldr" and insn.operands[1].type == CS_OP_MEM:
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
                            for d, n in syms:
                                if d == tgt:
                                    extra = f"  ; {n}"
                                    break
                            else:
                                best = None
                                for d, n in syms:
                                    if d <= tgt:
                                        best = (d, n)
                                    else:
                                        break
                                if best:
                                    extra = f"  ; {best[1]}+{tgt - best[0]:x}"
                safe = extra.encode("cp1252", "replace").decode("cp1252")
                print(f"  0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{safe}")
                if insn.mnemonic in ("ret", "retaa") and insn.address > imp_va + 4:
                    break

print("done")
