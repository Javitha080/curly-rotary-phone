"""hact_dec13: (1) -[DeviceType init] boot-args gap 0x1002ebca0-0x1002ebd24
(2) -[GestaltHlpr getBoolAnswer:] @0x1002e4b9c. Same resolvers as dec12."""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
TEXT_VA = 0x100000000
data = open(BIN, "rb").read()

ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
symoff = nsyms = stroff = None
segments = []
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x2:
        symoff, nsyms, stroff, _ = struct.unpack_from("<IIII", data, off + 8)
    elif cmd == 0x19:
        segname = data[off + 8:off + 24].split(b"\0")[0].decode()
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
        segments.append((vmaddr, vmsize, fileoff, filesize, segname))
    off += cmdsz

syms = []
for i in range(nsyms):
    so, sc, ti, si, d = struct.unpack_from("<IBBHQ", data, symoff + i * 16)
    name = data[stroff + so:stroff + so + 200].split(b"\0")[0].decode("latin1")
    if d:
        syms.append((d, name))
syms.sort()


def lookup(va):
    best = None
    for d, n in syms:
        if d <= va:
            best = (d, n)
        else:
            break
    if best and va - best[0] < 0x40000:
        return best
    return None


def va2off(va):
    for vmaddr, vmsize, fileoff, filesize, name in segments:
        if vmaddr <= va < vmaddr + filesize:
            return fileoff + (va - vmaddr)
    return None


def cfstr(va):
    o = va2off(va)
    if o is None:
        return None
    isa, flags, ptr, length = struct.unpack_from("<QQQQ", data, o)
    str_va = (ptr & 0xFFFFFFFFF) + 0x100000000
    so = va2off(str_va)
    if so is None:
        return None
    raw = data[so:so + min(length, 300)]
    try:
        return raw.decode("utf-8")
    except UnicodeDecodeError:
        return raw.decode("latin1")


md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = True


def dump(start, end, title):
    print(f"== {title} 0x{start:x}-0x{end:x} ==")
    pending = {}
    o = start - TEXT_VA
    for insn in md.disasm(data[o:o + (end - start)], start):
        extra = ""
        if insn.mnemonic == "adrp":
            for op in insn.operands:
                if op.type == CS_OP_IMM:
                    pending[insn.reg_name(insn.operands[0].reg)] = op.imm
        elif insn.mnemonic == "add" and len(insn.operands) >= 3:
            dst = insn.reg_name(insn.operands[0].reg)
            src = insn.reg_name(insn.operands[1].reg)
            if src in pending and insn.operands[2].type == CS_OP_IMM:
                va = pending[src] + insn.operands[2].imm
                if 0x1003e0000 <= va <= 0x1003fbfff:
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
                    if 0x1003e0000 <= va <= 0x1003fbfff:
                        s = cfstr(va)
                        if s is not None:
                            extra = f'  ; cfstring 0x{va:x} = "{s}"'
                    elif 0x1003f9d00 <= va <= 0x1003f9e00:
                        extra = f"  ; const 0x{va:x}"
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


dump(0x1002ebca0, 0x1002ebd24, "init boot-args gap")
print()
dump(0x1002e4b9c, 0x1002e4cc0, "GestaltHlpr getBoolAnswer:")
