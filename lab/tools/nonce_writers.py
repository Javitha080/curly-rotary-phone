"""nonce_writers.py: find all callers of the setActivationNonce: objc stub
(0x100351aa0) and activationNonce getter (0x10034f700) in mobileactivationd,
plus any 'activationNonce'/'ActivationNonce' string/slot refs, to map which
methods write the gate ivar.
"""
import pathlib
import struct

import lief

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


# confirm stub addresses via symbols
want = ("_objc_msgSend$setActivationNonce:", "_objc_msgSend$activationNonce",
        "_objc_msgSend$setActivationSessionClientName:",
        "_objc_msgSend$activationSessionClientName")
stubs = {}
for d, n in syms:
    if n in want:
        stubs[n] = d
        print(f"stub {n} = 0x{d:x}")

# scan bl targets
targets = {v: k for k, v in stubs.items()}
print("\n== callers ==")
for off4 in range(0, 0x3d0000, 4):
    w = struct.unpack_from("<I", data, off4)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000:
            imm -= 0x4000000
        pc = TEXT_VA + off4
        tgt = pc + imm * 4
        if tgt in targets:
            lk = lookup(pc)
            ctx = f"{lk[1]}+{pc - lk[0]:x}" if lk else "?"
            print(f"  {targets[tgt]} <- 0x{pc:x}  {ctx}")

# 'activationNonce' cfstring/slot refs
print("\n== activationNonce strings ==")
B = lief.parse(BIN)
REL = {r.address: r.target for r in B.relocations}


def cfstr(va):
    # va2off
    o = None
    for vmaddr, vmsize, fileoff, filesize in segments:
        if vmaddr <= va < vmaddr + filesize:
            o = fileoff + (va - vmaddr)
            break
    if o is None:
        return None
    isa, flags, ptr, length = struct.unpack_from("<QQQQ", data, o)
    if flags not in (0x7c8, 0x7c0, 0x7d0):
        return None
    str_va = (ptr & 0xFFFFFFFFF) + 0x100000000
    so = None
    for vmaddr, vmsize, fileoff, filesize in segments:
        if vmaddr <= str_va < vmaddr + filesize:
            so = fileoff + (str_va - vmaddr)
            break
    if so is None:
        return None
    try:
        return data[so:so + min(length, 300)].decode("utf-8")
    except UnicodeDecodeError:
        return None


for slot, tgt in sorted(REL.items()):
    s = cfstr(tgt)
    if s and "nonce" in s.lower():
        print(f"  slot 0x{slot:x} -> {s!r}")
