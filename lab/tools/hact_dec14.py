"""hact_dec14: (1) cstring presence of Factory/Hactivation option-like names
(2) code xrefs to cfstrings: hactivationEnabled 0x1003f5f68,
    ShouldHactivate 0x1003eee28, allow-hactivation 0x1003eed68.
"""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
TEXT_VA = 0x100000000
data = open(BIN, "rb").read()

ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
segments = []
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x19:
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
        segments.append((vmaddr, vmsize, fileoff, filesize))
    off += cmdsz


def va2off(va):
    for vmaddr, vmsize, fileoff, filesize in segments:
        if vmaddr <= va < vmaddr + filesize:
            return fileoff + (va - vmaddr)
    return None


# (1) cstring sweep
print("== cstring needles ==")
for needle in (b"AllowFactoryActivation", b"FactoryActivated", b"FactoryActivation",
               b"hactivationEnabled", b"Hactivation", b"Factory"):
    start, hits = 0, 0
    while hits < 12:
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
        print(f"  0x{va:x}: {raw.decode()[:160]}" if va else f"  (no va): {raw[:80]}")
        hits += 1
    if hits == 0:
        print(f"  {needle.decode()}: ABSENT")

# (2) cfstring xrefs: scan adrp+add and adrp+ldr for target cfstring VAs
TARGETS = {
    0x1003f5f68: "hactivationEnabled",
    0x1003eee28: "ShouldHactivate",
    0x1003eed68: "allow-hactivation",
}
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = True

# collect all adrp bases per page, then add/ldr offsets
pending = {}
print("\n== cfstring xrefs ==")
hits = {t: [] for t in TARGETS}
for off4 in range(0, 0x3d0000, 4):
    w = struct.unpack_from("<I", data, off4)[0]
    pc = TEXT_VA + off4
    # adrp
    if (w & 0x9F000000) == 0x90000000:
        rd = w & 31
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= 1 << 21
        pending[rd] = (pc & ~0xFFF) + (imm << 12)
        continue
    # add imm
    if (w & 0xFFC00000) == 0x91000000:
        rd = w & 31
        rn = (w >> 5) & 31
        if rn in pending:
            imm12 = (w >> 10) & 0xFFF
            sh = (w >> 22) & 1
            va = pending[rn] + (imm12 << (12 if sh else 0))
            if va in TARGETS:
                hits[va].append((pc, "add"))
            pending[rd] = pending[rn]
        continue
    # ldr imm (64)
    if (w & 0xFFC00000) == 0xF9400000:
        rn = (w >> 5) & 31
        if rn in pending:
            va = pending[rn] + (((w >> 10) & 0xFFF) * 8)
            if va in TARGETS:
                hits[va].append((pc, "ldr"))
        continue

# symbol lookup for context
symoff = nsyms = stroff = None
off = 32
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x2:
        symoff, nsyms, stroff, _ = struct.unpack_from("<IIII", data, off + 8)
    off += cmdsz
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


for t, name in TARGETS.items():
    print(f"\n[{name}] cfstring 0x{t:x}: {len(hits[t])} xref(s)")
    for pc, kind in hits[t]:
        lk = lookup(pc)
        ctx = f"{lk[1]}+{pc - lk[0]:x}" if lk else "?"
        print(f"  0x{pc:x} {kind}  {ctx}")
