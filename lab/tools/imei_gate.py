"""imei_gate.py: (1) find 'Invalid IMEI/MEID' cstring + code xrefs -> gate function
(2) dump the gate function with slot-aware resolution to see option reads.
(3) print keys + IMEI-ish fields of one sample activation record.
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


# (1) cstring search
print("== 'Invalid IMEI' strings ==")
needles = (b"Invalid IMEI", b"IMEI/MEID", b"IMEI")
imei_cstrings = []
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
        if "Invalid IMEI" in txt or "MEID" in txt:
            print(f"  0x{va:x}: {txt[:160]}")
            imei_cstrings.append((va, txt))

# (2) find cfstring objects for those cstrings, then code xrefs
B = lief.parse(BIN)
REL = {r.address: r.target for r in B.relocations}
slotmap = {}
for slot, tgt in REL.items():
    s = cfstr(tgt)
    if s is not None:
        slotmap[slot] = s

# cfstring objects pointing at the IMEI cstrings
imei_cfstrs = set()
for vm, doff, dsz in ((0x1003d0000, 0x3d0000, 0x2c000), (0x1003fc000, 0x3fc000, 0x8000)):
    for o in range(doff, doff + dsz - 32, 8):
        q = struct.unpack_from("<QQQQ", data, o)
        if q[1] in (0x7c8, 0x7c0, 0x7d0):
            s_off = q[2] & 0x7FFFFFFFFFF
            if 0 <= s_off < len(data):
                e = data.find(b"\x00", s_off)
                s = data[s_off:e]
                for cva, txt in imei_cstrings:
                    if s == txt.encode():
                        imei_cfstrs.add(vm + (o - doff))
                        print(f"cfstring for {txt[:40]!r} @ 0x{vm + (o - doff):x}")

# xrefs (adrp+add and adrp+ldr)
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


targets = imei_cfstrs
pending = {}
hits = []
for off4 in range(0, 0x3fc000, 4):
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
            if va in targets:
                hits.append((pc, "add"))
            pending[rd] = pending[rn]
        continue
    if (w & 0xFFC00000) == 0xF9400000:
        rn = (w >> 5) & 31
        if rn in pending:
            va = pending[rn] + (((w >> 10) & 0xFFF) * 8)
            if va in targets:
                hits.append((pc, "ldr"))

print("\n== xrefs to IMEI cfstrings ==")
gate_fn = None
for pc, kind in hits:
    lk = lookup(pc)
    ctx = f"{lk[1]}+{pc - lk[0]:x}" if lk else "?"
    print(f"  0x{pc:x} {kind}  {ctx}")
    if gate_fn is None and lk:
        gate_fn = pc - (pc - lk[0]) if False else None

# (3) sample record
import plistlib
rec_path = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\poc\record11-main"
    r"\record11-main\sample_records\00000000000_activation_record.plist")
p = plistlib.loads(rec_path.read_bytes())
print(f"\n== sample record keys ({len(p)}) ==")
for k in sorted(p):
    v = p[k]
    if isinstance(v, bytes):
        print(f"  {k}: <data {len(v)}B>")
    else:
        print(f"  {k}: {str(v)[:160]}")
