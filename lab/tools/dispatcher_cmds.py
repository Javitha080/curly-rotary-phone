"""dispatcher_cmds.py: dump MAD lockdown dispatcher command slots
0x1003d1558-0x1003d1588 (and neighbors) -> cfstring command names, plus
dump dispatcher 0x1002e55c0-0x1002e6540 region enough to map name->handler.
Also search all cfstrings containing 'nbrick'/'nbrickDevice' and the
unbrickDeviceWithCompletionBlock method (0x10032e5fc?) for its command key.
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

# slots 0x1003d1540-0x1003d15c0 (command table region)
print("== command slot region ==")
for a in range(0x1003d1540, 0x1003d15c0, 8):
    tgt = REL.get(a)
    s = cfstr(tgt) if tgt else None
    print(f"  {hex(a)} -> {hex(tgt) if tgt else '-'}  {s!r}")

# search all cfstrings for unbrick-ish
print("\n== cfstrings with 'nbrick' or 'Brick' ==")
for slot, tgt in sorted(slotmap.items()):
    if tgt and ("nbrick" in tgt or "rick" in tgt):
        print(f"  {hex(slot)}: {tgt!r}")

# symbols around unbrickDeviceWithCompletionBlock
symoff, nsyms, stroff, _ = symtab
syms = []
for i in range(nsyms):
    so, sc, ti, si, d = struct.unpack_from("<IBBHQ", data, symoff + i * 16)
    if d:
        name = data[stroff + so:stroff + so + 200].split(b"\0")[0].decode("latin1")
        syms.append((d, name))
syms.sort()

print("\n== MobileActivationDaemon methods ==")
for d, n in syms:
    if "MobileActivationDaemon" in n or "unbrick" in n.lower():
        print(f"  {hex(d)}  {n}")
