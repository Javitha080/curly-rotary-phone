"""nonce_gate.py: locate 'Invalid activation nonce' + 'Invalid Randomness'
cstrings in mobileactivationd, find cfstrings + code xrefs, dump the gate
function with slot resolution to see what is compared and which option
(SkipActivationRandomnessCheck) short-circuits it.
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


# (1) cstrings
print("== cstrings ==")
needles = (b"Invalid activation nonce", b"Invalid Randomness", b"activation nonce")
found = []
for needle in needles:
    start = 0
    while True:
        i = data.find(needle, start)
        if i < 0:
            break
        start = i + 1
        s = i
        while s > 0 and data[s - 1] != 0:
            s -= 1
        e = i
        while e < len(data) and data[e] != 0:
            e += 1
        raw = data[s:e]
        if not raw or not all(32 <= c < 127 for c in raw):
            continue
        va = None
        for vmaddr, vmsize, fileoff, filesize in segments:
            if fileoff <= s < fileoff + filesize:
                va = vmaddr + (s - fileoff)
                break
        txt = raw.decode()
        if txt not in [f[1] for f in found]:
            print(f"  0x{va:x}: {txt[:160]}")
            found.append((va, txt))

B = lief.parse(BIN)
REL = {r.address: r.target for r in B.relocations}
slotmap = {}
for slot, tgt in REL.items():
    s = cfstr(tgt)
    if s is not None:
        slotmap[slot] = s

# (2) cfstrings pointing at those cstrings
targets_cfstr = set()
for vm, doff, dsz in ((0x1003d0000, 0x3d0000, 0x2c000), (0x1003fc000, 0x3fc000, 0x8000)):
    for o in range(doff, doff + dsz - 32, 8):
        q = struct.unpack_from("<QQQQ", data, o)
        if q[1] in (0x7c8, 0x7c0, 0x7d0):
            s_off = q[2] & 0x7FFFFFFFFFF
            if 0 <= s_off < len(data):
                e = data.find(b"\x00", s_off)
                s = data[s_off:e]
                for cva, txt in found:
                    if s == txt.encode():
                        cfva = vm + (o - doff)
                        targets_cfstr.add(cfva)
                        print(f"cfstring for {txt[:50]!r} @ 0x{cfva:x}")

# (3) xrefs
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


pending = {}
hits = []
for off4 in range(0, 0x3d0000, 4):
    w = struct.unpack_from("<I", data, off4)[0]
    pc = TEXT_VA + off4
    if (w & 0x9F000000) == 0x90000000:
        rd = w & 31
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= 1 << 21
        pending[rd] = (pc & ~0xFFF) + (imm << 12)
        continue
    if (w & 0xFFC00000) == 0x91000000:
        rd = w & 31
        rn = (w >> 5) & 31
        if rn in pending:
            imm12 = (w >> 10) & 0xFFF
            sh = (w >> 22) & 1
            va = pending[rn] + (imm12 << (12 if sh else 0))
            if va in targets_cfstr:
                hits.append((pc, "add"))
            pending[rd] = pending[rn]
        continue
    if (w & 0xFFC00000) == 0xF9400000:
        rn = (w >> 5) & 31
        if rn in pending:
            va = pending[rn] + (((w >> 10) & 0xFFF) * 8)
            if va in targets_cfstr:
                hits.append((pc, "ldr"))

print("\n== xrefs ==")
fns = set()
for pc, kind in hits:
    lk = lookup(pc)
    ctx = f"{lk[1]}+{pc - lk[0]:x}" if lk else "?"
    print(f"  0x{pc:x} {kind}  {ctx}")
    if lk:
        fns.add(lk[0])

# (4) dump each hit function front (first 0x180 bytes from fn start around hit)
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
                    s = cfstr(va)
                    if s is not None:
                        extra = f'  ; cfstring 0x{va:x} = "{s}"'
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
                        s = cfstr(va)
                        if s is not None:
                            extra = f'  ; cfstring 0x{va:x} = "{s}"'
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


# dump +-0x100 around each hit, dedup by function
seen = set()
for pc, kind in hits:
    lk = lookup(pc)
    if not lk:
        continue
    fn = lk[0]
    if fn in seen:
        continue
    seen.add(fn)
    start = max(fn, pc - 0x100)
    dump(start, pc + 0x60, f"{lk[1]} around hit 0x{pc:x}")
