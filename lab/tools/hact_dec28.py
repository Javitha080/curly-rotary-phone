"""hact_dec28: follow the short-circuit log through its data slot.

- fixed cfstr (dec25 36-bit mask formula)
- decode _kMAApplicationID cfstring content (gate input string)
- find the GOT/data slot whose target is cfstring 0x1003f00e8, then every
  code site loading that slot -> containing function dump + callers
- introspect LIEF chained-fixups API for the two predicate stubs' imports

Evidence: lab/logs/hact_dec28.txt
"""
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM, CS_OP_MEM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
CF_LOG = 0x1003f00e8
GATE_GLOBAL = 0x1003d1c68
STUBS = (0x10034f16c, 0x10034f17c)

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
    if flags not in (0x7c8, 0x7c0, 0x7d0, 0x7d8):
        return None
    str_va = (ptr & 0xFFFFFFFFF) + 0x100000000
    so = va2off(str_va)
    if so is None:
        str_va2 = ptr & 0xFFFFFFFF
        so = va2off(str_va2 + 0x100000000) if str_va2 < 0x10000000 else va2off(str_va2)
        if so is None:
            return None
    try:
        return data[so:so + min(length, 400)].decode("utf-8")
    except UnicodeDecodeError:
        return None


import lief  # noqa: E402

B = lief.parse(BIN)
print(f"lief: has_chained_fixups={getattr(B, 'has_chained_fixups', '?')}")
print("attrs:", [a for a in dir(B) if "chain" in a.lower() or "bind" in a.lower() or "reloc" in a.lower()])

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

# slot for our log cfstring
log_slots = [k for k, (t, s) in REL.items() if t == CF_LOG]
print(f"slots targeting cfstring 0x{CF_LOG:x}: {[hex(s) for s in log_slots]}")

# gate string content
print(f"\n_kMAApplicationID cfstring 0x1003eee68: {cfstr(0x1003eee68)!r}")
print(f"gate slot REL: {REL.get(GATE_GLOBAL)}")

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


# ---- find code sites loading the log slot ---------------------------
text = segments[0]
tbuf = data[text[2]:text[2] + text[3]]
want = set(log_slots)
sites = []
pend = {}
for insn in md.disasm(tbuf, text[0]):
    if insn.mnemonic == "adrp":
        for op in insn.operands:
            if op.type == CS_OP_IMM:
                pend[insn.reg_name(insn.operands[0].reg)] = op.imm
    elif insn.mnemonic == "add" and len(insn.operands) >= 3:
        dst = insn.reg_name(insn.operands[0].reg)
        src = insn.reg_name(insn.operands[1].reg)
        if src in pend and insn.operands[2].type == CS_OP_IMM:
            va = pend[src] + insn.operands[2].imm
            if va in want:
                sites.append(insn.address)
            pend[dst] = va
    elif insn.mnemonic == "ldr" and insn.operands[1].type == CS_OP_MEM:
        try:
            mem = insn.operands[1].mem
            base = insn.reg_name(mem.base)
            if base in pend:
                va = pend[base] + mem.disp
                if va in want:
                    sites.append(insn.address)
        except (AttributeError, IndexError):
            pass

print(f"\nsites loading log slot: {[hex(s) for s in sites]}")
for s in sites:
    print(f"  0x{s:x} in {lookup(s)}")

if sites:
    fn = lookup(sites[0])
    fn_start = fn[0]
    nxt = [d for d, n in syms if d > fn_start]
    fn_end = min(nxt) if nxt else fn_start + 0x3000
    # if sites span multiple functions, dump each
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
        for insn in md.disasm(tbuf, text[0]):
            if insn.mnemonic == "bl":
                for op in insn.operands:
                    if op.type == CS_OP_IMM and op.imm == fs:
                        print(f"    0x{insn.address:x} in {lookup(insn.address)}")

# ---- chained fixups introspection for stub imports -------------------
print("\n== stub imports via chained fixups ==")
try:
    cf = B.chained_fixups
    print("chained_fixups type:", type(cf))
    print("attrs:", [a for a in dir(cf) if not a.startswith("_")])
except Exception as e:
    print("chained_fixups err:", e)

for st in STUBS:
    so = va2off(st)
    pend = {}
    got = None
    for insn in md.disasm(data[so:so + 32], st):
        if insn.mnemonic == "adrp":
            for op in insn.operands:
                if op.type == CS_OP_IMM:
                    pend[insn.reg_name(insn.operands[0].reg)] = op.imm
        elif insn.mnemonic == "add" and len(insn.operands) >= 3:
            dst = insn.reg_name(insn.operands[0].reg)
            src = insn.reg_name(insn.operands[1].reg)
            if src in pend and insn.operands[2].type == CS_OP_IMM:
                pend[dst] = pend[src] + insn.operands[2].imm
        elif insn.mnemonic == "ldr" and insn.operands[1].type == CS_OP_MEM:
            mem = insn.operands[1].mem
            base = insn.reg_name(mem.base)
            if base in pend:
                got = pend[base] + mem.disp
        elif insn.mnemonic == "braa":
            break
    print(f"  stub 0x{st:x} GOT 0x{got:x} raw=0x{struct.unpack_from('<Q', data, va2off(got))[0]:x} REL={REL.get(got)}")

print("done")
