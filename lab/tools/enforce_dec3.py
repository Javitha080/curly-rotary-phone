"""enforce_dec3: (a) locate -[DeviceType ucrt_enforced] implementation
(selector in __objc_methname -> __objc_methodlist imp), (b) full dump of
___dealwith_activation_block_invoke (find fn start via symbols) and its
parent _dealwith_activation to see whether the non-fatal path (cbz w0 ->
0x1002fcaf0) leads to state flip / continued activation.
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
sect = {}
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x19:
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
        segments.append((vmaddr, vmsize, fileoff, filesize))
    elif cmd == 0x2:
        symtab = struct.unpack_from("<IIII", data, off + 8)
    elif cmd == 0x1E:  # LC_SEGMENT_64
        nsects = struct.unpack_from("<I", data, off + 64)[0]
        so = off + 72
        for _s in range(nsects):
            sname = data[so:so + 16].split(b"\0")[0].decode("latin1")
            segname = data[so + 16:so + 32].split(b"\0")[0].decode("latin1")
            addr, size = struct.unpack_from("<QQ", data, so + 32)
            sect[f"{segname}.{sname}"] = (addr, size)
            so += 80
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


# (a) find "ucrt_enforced" selector string in __objc_methname
needle = b"ucrt_enforced\x00"
sel_va = None
idx = data.find(needle)
for vmaddr, vmsize, fileoff, filesize in segments:
    if fileoff <= idx < fileoff + filesize:
        sel_va = vmaddr + (idx - fileoff)
        break
print(f"[a] selector 'ucrt_enforced' VA: {hex(sel_va) if sel_va else 'NOT FOUND'}")

# find selector refs: objc methlist entries store name as chained-fixup pointer
# simpler: scan relocations whose target == sel_va (rel32/chained) - do raw scan:
# entry layout in __objc_methname rel: search for pointer value encoding
# Instead scan __objc_const methodlists: each method_t = {name*, types*, imp}
# name stored via chained fixups; find slot relocs -> target sel_va
# scan __objc_const (and DATA) for method_t name fields pointing at the selector
for sec in ("DATA.__objc_const", "__DATA.__objc_const", "DATA.__objc_data"):
    r = sect.get(sec)
    if not r:
        continue
    sa, ss = r
    for a in range(sa, sa + ss, 8):
        o = va2off(a)
        if o is None:
            continue
        raw = struct.unpack_from("<Q", data, o)[0]
        if raw == sel_va or (raw & 0xFFFFFFFFF) + 0x100000000 == sel_va:
            o2 = va2off(a + 16)
            imp_raw = struct.unpack_from("<Q", data, o2)[0] if o2 else 0
            imp = imp_raw
            if a + 16 in REL:
                imp = REL[a + 16]
            elif not (0x100000000 <= imp_raw < 0x100400000):
                imp = (imp_raw & 0xFFFFFFFFF) + 0x100000000
            lk = lookup(imp)
            print(f"    method_t @ {hex(a)} ({sec}) imp={hex(imp)} -> {lk[1] if lk else '?'}")
            dump_start = imp
            # dump the impl
            md0 = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

# (b) dump dealwith block + parent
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


# block invoke dump: fixed range
dump(0x1002fca04, 0x1002fcc74, "___dealwith_activation_block_invoke")

# parent: _dealwith_activation front (short-circuit fn) + where it builds the block
dump(0x1002f401c, 0x1002f41a0, "_dealwith_activation front")
