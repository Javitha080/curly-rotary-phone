"""hact_dec26: three questions in one pass.

1. Where does the log "Hactivation is enabled, short circuiting activation
   state to Activated." fire from? (cfstring -> code xref -> containing
   function -> full annotated dump). Does the short-circuit re-check state
   at query time or read only the init-time ivar?
2. What is the master-gate global at 0x1003d1c68 (DeviceType init loads it,
   UTF8String -> two predicates -> ivar +0x16/+0x18; +0x16==1 gates ALL
   hactivation logic)?
3. Resolve stubs 0x10034f16c / 0x10034f17c (the two predicates) to symbol
   names via GOT relocations.

Evidence: lab/logs/hact_dec26.txt
"""
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM, CS_OP_MEM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
LOGSTR = "Hactivation is enabled, short circuiting activation state to Activated."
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
    str_va = ptr if ptr > 0x100000000 else (ptr & 0xFFFFFFFFF) + 0x100000000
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
symreloc = {}
for slot, (tgt, sname) in REL.items():
    s = cfstr(tgt)
    if s is not None:
        slotmap[slot] = s
    if sname:
        symreloc[slot] = sname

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

# ---- 1) locate log cstring + its cfstring + code xref -----------------
print("== 1) log-string xref chain ==")
needle = LOGSTR.encode()
idx = data.find(needle)
print(f"  cstring file-off 0x{idx:x}")
# map file off -> VA
log_va = None
for vmaddr, vmsize, fileoff, filesize in segments:
    if fileoff <= idx < fileoff + filesize:
        log_va = vmaddr + (idx - fileoff)
        break
print(f"  cstring VA 0x{log_va:x}" if log_va else "  VA unresolved")

cf_va = None
for vmaddr, vmsize, fileoff, filesize in segments:
    if "DATA" not in hex(vmaddr) and vmaddr < 0x100300000:
        continue
    o = fileoff
    end = fileoff + min(filesize, 0x200000)
    while o + 32 <= end:
        isa, flags, ptr, length = struct.unpack_from("<QQQQ", data, o)
        if flags in (0x7c8, 0x7c0, 0x7d0, 0x7d8) and 0x100000000 < ptr < 0x100600000:
            if ptr == log_va:
                cf_va = vmaddr + (o - fileoff)
                print(f"  cfstring VA 0x{cf_va:x} len={length}")
                break
        o += 8
    if cf_va:
        break
if not cf_va:
    # brute: scan whole file for the pointer pattern
    pat = struct.pack("<Q", log_va)
    p = 0
    while True:
        p = data.find(pat, p)
        if p < 0:
            break
        print(f"  ptr to cstring at file 0x{p:x}")
        p += 8

if cf_va:
    # scan __TEXT for adrp/add producing cf_va
    text = segments[0]
    to = text[2]
    tbuf = data[to:to + text[3]]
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
                if va == cf_va:
                    sites.append(insn.address)
                pend[dst] = pend[src]
    print(f"  code sites: {[hex(s) for s in sites]}")
    for s in sites:
        lk = lookup(s)
        print(f"    0x{s:x} in {lk}")

    if sites:
        fn = lookup(sites[0])
        fn_start = fn[0]
        # function end = next symbol
        nxt = [d for d, n in syms if d > fn_start]
        fn_end = min(nxt) if nxt else fn_start + 0x2000
        print(f"\n== dump {fn[1]} 0x{fn_start:x}-0x{fn_end:x} ==")
        pend = {}
        for insn in md.disasm(data[va2off(fn_start):va2off(fn_end)], fn_start):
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
                    pend[dst] = pend[src]
            elif insn.mnemonic == "ldr" and len(insn.operands) >= 2 and insn.operands[1].type == CS_OP_MEM:
                try:
                    mem = insn.operands[1].mem
                    base = insn.reg_name(mem.base)
                    if base in pend:
                        va = pend[base] + mem.disp
                        if va in slotmap:
                            extra = f'  ; SLOT "{slotmap[va]}"'
                        elif va in symreloc:
                            extra = f'  ; reloc {symreloc[va]}'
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
            safe = extra.encode("cp1252", "replace").decode("cp1252")
            print(f"  0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{safe}")

# ---- 2) master-gate global ------------------------------------------
print("\n== 2) gate global ==")
o = va2off(GATE_GLOBAL)
val = struct.unpack_from("<Q", data, o)[0]
print(f"  [0x{GATE_GLOBAL:x}] = 0x{val:x}")
if val:
    lk = lookup(val)
    print(f"    lookup: {lk}")
    s = cfstr(val)
    print(f"    cfstr: {s!r}")
    # objc class? try class name via class name offset heuristics: pointee is isa -> name at +0x10?
    oo = va2off(val)
    if oo:
        q = struct.unpack_from("<Q", data, oo)[0]
        print(f"    pointee[0] = 0x{q:x} (isa?)")
        # class name pointer often at +0x10 in class_ro -> try read val+0x10
        for delta in (8, 0x10, 0x18):
            qq = struct.unpack_from("<Q", data, oo + delta)[0]
            qo = va2off(qq)
            if qo and 0x100000000 <= qq < 0x100600000:
                # maybe name pointer
                no = va2off(qq)
                if no:
                    # try as cstring directly
                    raw = data[no:no + 80].split(b"\0")[0]
                    if raw and all(32 <= c < 127 for c in raw) and len(raw) > 2:
                        print(f"    +{delta} -> cstring {raw!r}")

# ---- 3) resolve stubs ------------------------------------------------
print("\n== 3) stub resolution ==")
for st in STUBS:
    print(f"  stub 0x{st:x}:")
    so = va2off(st)
    pend = {}
    got = None
    for insn in md.disasm(data[so:so + 32], st):
        print(f"    0x{insn.address:x}: {insn.mnemonic} {insn.op_str}")
        if insn.mnemonic == "adrp":
            for op in insn.operands:
                if op.type == CS_OP_IMM:
                    pend[insn.reg_name(insn.operands[0].reg)] = op.imm
        elif insn.mnemonic in ("ldr",) and insn.operands[1].type == CS_OP_MEM:
            mem = insn.operands[1].mem
            base = insn.reg_name(mem.base)
            if base in pend:
                got = pend[base] + mem.disp
    if got is not None:
        print(f"    GOT slot 0x{got:x} -> {symreloc.get(got, REL.get(got))}")

print("done")
