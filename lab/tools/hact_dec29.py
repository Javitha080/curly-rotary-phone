"""hact_dec29: correct text-segment selection + LIEF bindings for stubs.

- print segment table, pick the segment containing DeviceType init
- re-run log-cfstring (0x1003f00e8) adrp/add site scan over real __TEXT
- dump containing function + callers
- resolve stub GOT imports via B.bindings (dyld bind ordinals 0x14d/0x14e)

Evidence: lab/logs/hact_dec29.txt
"""
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM, CS_OP_MEM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
CF_LOG = 0x1003f00e8
STUBS = (0x10034f16c, 0x10034f17c)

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

print("segments:")
for s in segments:
    print(f"  {s[0]:16s} vm=0x{s[1]:x}+0x{s[2]:x} file=0x{s[3]:x}+0x{s[4]:x}")

TEXT = None
for s in segments:
    if s[1] <= 0x1002eb6c8 < s[1] + s[2] and s[4] > 0:
        TEXT = s
        break
print(f"text segment: {TEXT[0]}")
tb, tvma, tvmsz, toff, tfsz = TEXT[0], TEXT[1], TEXT[2], TEXT[3], TEXT[4]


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
    elif insn.mnemonic == "bl":
        tgt = None
        for op in insn.operands:
            if op.type == CS_OP_IMM:
                tgt = op.imm
        if tgt:
            lk = lookup(tgt)
            if lk:
                extra = f"  ; {lk[1]}" if lk[0] == tgt else f"  ; {lk[1]}+{tgt - lk[0]:x}"
    return extra


# ---- 1) sites referencing log cfstring ------------------------------
print(f"\n== log cfstring 0x{CF_LOG:x}: {cfstr(CF_LOG)!r}")
tbuf = data[toff:toff + tfsz]
sites = []
pend = {}
insns = list(md.disasm(tbuf, tvma))
print(f"disassembled {len(insns)} instructions")
for insn in insns:
    if insn.mnemonic == "adrp":
        for op in insn.operands:
            if op.type == CS_OP_IMM:
                pend[insn.reg_name(insn.operands[0].reg)] = op.imm
    elif insn.mnemonic == "add" and len(insn.operands) >= 3:
        dst = insn.reg_name(insn.operands[0].reg)
        src = insn.reg_name(insn.operands[1].reg)
        if src in pend and insn.operands[2].type == CS_OP_IMM:
            va = pend[src] + insn.operands[2].imm
            if va == CF_LOG:
                sites.append(insn.address)
            pend[dst] = va
    elif insn.mnemonic == "ldr" and insn.operands[1].type == CS_OP_MEM:
        try:
            mem = insn.operands[1].mem
            base = insn.reg_name(mem.base)
            if base in pend:
                va = pend[base] + mem.disp
                if va == CF_LOG:
                    sites.append(insn.address)
        except (AttributeError, IndexError):
            pass
print(f"sites: {[hex(s) for s in sites]}")
for s in sites:
    print(f"  0x{s:x} in {lookup(s)}")

fns = {}
for s in sites:
    f = lookup(s)
    fns[f[0]] = f
for fs, f in sorted(fns.items()):
    nxt = [d for d, n in syms if d > fs]
    fe = min(nxt) if nxt else fs + 0x3000
    print(f"\n== dump {f[1]} 0x{fs:x}-0x{fe:x} ==")
    pend = {}
    for insn in md.disasm(data[va2off(fs):va2off(fe)], fs):
        extra = annotate(insn, pend)
        safe = extra.encode("cp1252", "replace").decode("cp1252")
        mark = " <<<" if insn.address in sites else ""
        print(f"  0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{safe}{mark}")
    print("  -- callers --")
    for insn in insns:
        if insn.mnemonic == "bl":
            for op in insn.operands:
                if op.type == CS_OP_IMM and op.imm == fs:
                    print(f"    0x{insn.address:x} in {lookup(insn.address)}")

# ---- 2) bindings for stub GOTs --------------------------------------
print("\n== bindings ==")
try:
    binds = B.bindings
    print(f"{len(binds)} bindings; sample attrs: {[a for a in dir(binds[0]) if not a.startswith('_')] if binds else None}")
    want = {0x1003faed0, 0x1003faed8}
    for b in binds:
        addr = getattr(b, "address", None)
        if addr in want:
            sym = getattr(b, "symbol", None)
            print(f"  0x{addr:x} -> {getattr(sym, 'name', sym)}")
except Exception as e:
    print("bindings err:", e)

print("done")
