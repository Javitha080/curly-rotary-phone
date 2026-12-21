"""enforce_dec9: find bl callers of _dealwith_activation (0x1002f401c) and
___dealwith_activation_block_invoke (0x1002fca04) via block literal embeds;
dump +-0x80 around each caller to identify the trigger command/flow.
Also scan __DATA for block literals embedding invoke 0x1002fca04
(block struct: [isa/flags..., invoke@+8 or +16]) by searching adrp+add in
code that loads the block descriptor containing the invoke.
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


TARGETS = {0x1002f401c: "_dealwith_activation", 0x1002fca04: "block_invoke"}

print("== bl callers ==")
callers = []
for off4 in range(0, 0x3d0000, 4):
    w = struct.unpack_from("<I", data, off4)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000:
            imm -= 0x4000000
        pc = TEXT_VA + off4
        tgt = pc + imm * 4
        if tgt in TARGETS:
            lk = lookup(pc)
            print(f"  0x{pc:x}: bl {TARGETS[tgt]}   in {lk[1] if lk else '?'}"
                  f"{'' if not lk or lk[0]==pc else '+'+hex(pc-lk[0])}")
            callers.append((pc, tgt, lk))

# block literal embed: search DATA for pointer to 0x1002fca04 (invoke field)
print("\n== block literal data refs to 0x1002fca04 ==")
for o in range(0, len(data) - 8, 8):
    raw = struct.unpack_from("<Q", data, o)[0]
    val = raw if 0x100000000 <= raw < 0x100400000 else (raw & 0xFFFFFFFFF) + 0x100000000 if (raw & 0xFFFFFFFF00000000) == 0x100000000 else 0
    if val == 0x1002fca04:
        # find va
        for vmaddr, vmsize, fileoff, filesize in segments:
            if fileoff <= o < fileoff + filesize:
                va = vmaddr + (o - fileoff)
                break
        else:
            va = 0
        lk = lookup(va)
        print(f"  field @ {hex(va)}  ({lk[1] if lk else 'data'})")
        # dump surrounding block struct (16 before .. 48 after)
        for k in range(-4, 8):
            oo = o + k * 8
            if 0 <= oo < len(data) - 8:
                v = struct.unpack_from("<Q", data, oo)[0]
                print(f"    {k*8:+3d}: {hex(v)}")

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


seen = set()
for pc, tgt, lk in callers:
    if not lk:
        continue
    fn = lk[0]
    if fn in seen:
        continue
    seen.add(fn)
    start = max(fn, pc - 0x80)
    dump(start, pc + 0xC0, f"{lk[1]} around call 0x{pc:x}")
