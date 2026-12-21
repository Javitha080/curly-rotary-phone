"""hact_dec12: fill the -[DeviceType init] gap 0x1002eba04-0x1002ebc60.
Resolves bl targets via symtab and adrp/add cfstring loads via fixup decode
(ptr & 0xFFFFFFFFF) + 0x100000000."""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
TEXT_VA = 0x100000000
data = open(BIN, "rb").read()

# symtab
ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
symoff = nsyms = stroff = None
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x2:
        symoff, nsyms, stroff, _ = struct.unpack_from("<IIII", data, off + 8)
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

def cstr(va):
    o = va - TEXT_VA
    if 0 <= o < len(data):
        end = data.find(b"\0", o)
        raw = data[o:end]
        try:
            return raw.decode("utf-8")
        except UnicodeDecodeError:
            return raw.decode("latin1")
    return None

def cfstring(va):
    o = va - 0x100000000  # __DATA_CONST in this binary sits after TEXT? use raw VA mapping
    # __DATA_CONST @0x1003d1000, file offset: TEXT ends 0x1003d0xxx; compute via segments
    # simpler: parse segments
    return None

# parse segments for VA->offset
segments = []
off = 32
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x19:  # LC_SEGMENT_64
        segname = data[off + 8:off + 24].split(b"\0")[0].decode()
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
        segments.append((vmaddr, vmsize, fileoff, filesize, segname))
    off += cmdsz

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

START, END = 0x1002eba04, 0x1002ebc60
print(f"== init gap 0x{START:x}-0x{END:x} ==")
pending_adrp = {}  # reg -> va
o = START - TEXT_VA
for insn in md.disasm(data[o:o + (END - START)], START):
    extra = ""
    if insn.mnemonic == "adrp":
        for op in insn.operands:
            if op.type == CS_OP_IMM:
                pending_adrp[insn.reg_name(insn.operands[0].reg)] = op.imm
    elif insn.mnemonic == "add" and len(insn.operands) >= 3:
        # add xN, xM, #imm  -> combine with pending adrp
        dst = insn.reg_name(insn.operands[0].reg)
        src = insn.reg_name(insn.operands[1].reg)
        if src in pending_adrp and insn.operands[2].type == CS_OP_IMM:
            va = pending_adrp[src] + insn.operands[2].imm
            if 0x1003e0000 <= va <= 0x1003fbfff:
                s = cfstr(va)
                if s is not None:
                    extra = f'  ; cfstring 0x{va:x} = "{s}"'
            pending_adrp[dst] = pending_adrp[src]
    elif insn.mnemonic == "ldr" and len(insn.operands) >= 2:
        # ldr xN, [xM, #imm] from adrp base
        src = insn.reg_name(insn.operands[1].reg) if insn.operands[1].type == 3 else None
        # operand type for memory: CS_OP_MEM == 3
        try:
            mem = insn.operands[1].mem
            base = insn.reg_name(mem.base)
            if base in pending_adrp and insn.operands[1].type == 3:
                va = pending_adrp[base] + mem.disp
                if 0x1003e0000 <= va <= 0x1003fbfff:
                    s = cfstr(va)
                    if s is not None:
                        extra = f'  ; cfstring 0x{va:x} = "{s}"'
                elif 0x1003f9000 <= va <= 0x1003fb000:
                    extra = f"  ; obj 0x{va:x}"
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
