"""hact_dec34: (a) fx.bindings introspection for GOT ordinals 0x14d/0x14e,
(b) absolute method entries via LIEF relocations targeting the
should_hactivate cstrings -> types + IMP -> dump.

Evidence: lab/logs/hact_dec34.txt
"""
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM, CS_OP_MEM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
SEL_VAS = (0x1003c40f5, 0x1003c49d6, 0x1003c7067)
GOT_SLOTS = (0x1003faed0, 0x1003faed8)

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

print("== (a) fx.bindings ==")
fx = B.dyld_chained_fixups
try:
    binds = list(fx.bindings)
    print(f"{len(binds)} bindings; attrs: {[a for a in dir(binds[0]) if not a.startswith('_')] if binds else None}")
    for b in binds:
        addr = getattr(b, "address", None)
        if addr in GOT_SLOTS:
            sym = getattr(b, "symbol", None)
            print(f"  slot 0x{addr:x} -> {getattr(sym, 'name', sym)}")
    if binds:
        b0 = binds[0]
        for a in ("address", "symbol", "ordinal", "addend", "target"):
            v = getattr(b0, a, None)
            print(f"  first.{a} = {getattr(v, 'name', v)}")
except Exception as e:
    print("err:", e)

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

print("\n== (b) method entries via relocations ==")
hits = []
for slot, (tgt, sname) in REL.items():
    if tgt in SEL_VAS:
        hits.append((slot, tgt))
        print(f"  slot 0x{slot:x} -> sel 0x{tgt:x} sym={sname}")
        # method entry? types at slot+8, imp at slot+16
        so = va2off(slot)
        if so:
            types_p, imp_p = struct.unpack_from("<QQ", data, so + 8)
            to = va2off(types_p)
            types = data[to:to + 40].split(b"\0")[0].decode("latin1") if to else f"(enc 0x{types_p:x})"
            print(f"    types={types!r} imp_raw=0x{imp_p:x}")

# try imp decode: imp may be chained-encoded; try REL for slot+16 too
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


# candidate IMPs: REL entry at slot+16 (rebase) or raw imp decode
cands = set()
for slot, tgt in hits:
    if (slot + 16) in REL:
        cands.add(REL[slot + 16][0])
        print(f"  slot+16 relocation -> 0x{REL[slot + 16][0]:x} {REL[slot + 16][1]}")

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = True
md.skipdata = True

for imp_va in sorted(cands):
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
                    best = None
                    for d, n in syms:
                        if d <= tgt:
                            best = (d, n)
                        else:
                            break
                    if best:
                        extra = f"  ; {best[1]}" if best[0] == tgt else f"  ; {best[1]}+{tgt - best[0]:x}"
        safe = extra.encode("cp1252", "replace").decode("cp1252")
        print(f"  0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{safe}")
        if insn.mnemonic in ("ret", "retaa") and insn.address > imp_va + 4:
            break

print("done")
