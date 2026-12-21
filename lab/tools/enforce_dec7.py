"""enforce_dec7: read ucrt_enforced getter thunk + ivar offset value, then
find all stores to that offset in mobileactivationd (init and elsewhere).
"""
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
TEXT_VA = 0x100000000
GETTER = 0x1002ec4f0
IVAR_SLOT = 0x1003fea68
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

# getter thunk
o = va2off(GETTER)
print("== ucrt_enforced getter ==")
for insn in md.disasm(data[o:o + 0x20], GETTER):
    print(f"  0x{insn.address:x}: {insn.mnemonic} {insn.op_str}")

# ivar offset value (uint64 at slot; chained fixup decode)
o = va2off(IVAR_SLOT)
raw = struct.unpack_from("<Q", data, o)[0]
print(f"\nivar slot raw = {hex(raw)}")
# ivar offsets are plain integers (not pointers) - typically small
print(f"ivar offset = {hex(raw & 0xFFFFFFFF)} (low32)")
IVAR_OFF = raw & 0xFFFFFFFF

# scan for STR/STRB to [xN, #IVAR_OFF] in text (offset must fit imm12 scaled)
# strb imm: 0x39000000 family (unsigned imm12, scale 0)
# str w: 0xB9000000 (scale 2)
# str x: 0xF9000000 (scale 3)
print(f"\n== stores to +{hex(IVAR_OFF)} ==")
for off4 in range(0, 0x3d0000, 4):
    w = struct.unpack_from("<I", data, off4)[0]
    pc = TEXT_VA + off4
    hit = None
    if (w & 0xFFC00000) == 0x39000000 and ((w >> 10) & 0xFFF) == IVAR_OFF:
        hit = "strb"
    elif (w & 0xFFC00000) == 0xB9000000 and ((w >> 10) & 0xFFF) * 4 == IVAR_OFF:
        hit = "str"
    elif (w & 0xFFC00000) == 0xF9000000 and ((w >> 10) & 0xFFF) * 8 == IVAR_OFF:
        hit = "str"
    elif (w & 0xFFC00000) == 0x39400000 and ((w >> 10) & 0xFFF) == IVAR_OFF:
        hit = "ldrb"
    if hit:
        lk = lookup(pc)
        print(f"  0x{pc:x}: {hit} [x?, #{hex(IVAR_OFF)}]  in {lk[1] if lk else '?'}"
              f"{'' if not lk or lk[0]==pc else '+'+hex(pc-lk[0])}")
