"""hact_dec15: resolve kMA* symbols (FactoryActivation option, DisableHactivation,
FactoryActivated state, hactivationEnabled) to CFString objects, find the __DATA
slots holding them (lief relocations), then code xrefs to those slots.
"""
import bisect
import pathlib
import struct

import lief

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RAW = pathlib.Path(BIN).read_bytes()

SEGS = ((0x100000000, 0x0, 0x3d0000),
        (0x1003d0000, 0x3d0000, 0x2c000),
        (0x1003fc000, 0x3fc000, 0x8000))


def va2off(va):
    for vm, off, sz in SEGS:
        if vm <= va < vm + sz:
            return off + (va - vm)
    return None


# symtab
ncmds = struct.unpack_from("<I", RAW, 16)[0]
off, symtab = 32, None
for _ in range(ncmds):
    cmd, sz = struct.unpack_from("<II", RAW, off)
    if cmd == 2:
        symtab = struct.unpack_from("<IIII", RAW, off + 8)
    off += sz
symoff, nsyms, stroff, _ = symtab
syms = []
for i in range(nsyms):
    strx, nt, ns, nd, nv = struct.unpack_from("<IBBHQ", RAW, symoff + i * 16)
    if nv == 0:
        continue
    e = RAW.find(b"\x00", stroff + strx)
    name = RAW[stroff + strx:e].decode("utf-8", "replace")
    syms.append((nv, name))

WANT_SYMS = ("_kMAOptionsFactoryActivationRequest", "_kMADisableHactivation",
             "_kMAFactoryActivationKey", "_kMAActivationStateFactoryActivated",
             "_kMASplunkHactivationEnabled", "_kMAHactivationEnabled",
             "_kMAActivationState")

found = {}
for va, name in syms:
    if name in WANT_SYMS:
        found[name] = va
        print(f"sym {name} @ 0x{va:x}")

# each kMA* symbol points at a CFString object (or is one). read the object.
B = lief.parse(BIN)
REL = {r.address: r.target for r in B.relocations}


def decode_cfstr(tgt_va):
    o = va2off(tgt_va)
    if o is None:
        return None
    q = struct.unpack_from("<QQQQ", RAW, o)
    if q[1] != 0x7c8:
        return None
    s_off = q[2] & 0x7FFFFFFFFFF
    e = RAW.find(b"\x00", s_off)
    return RAW[s_off:e].decode("utf-8", "replace"), q[3]


print("\n== symbol target decode ==")
sym_cfstr = {}
for name, va in found.items():
    d = decode_cfstr(va)
    if d:
        sym_cfstr[name] = (va, d[0])
        print(f"  {name}: CFString @0x{va:x} = {d[0]!r}")
    else:
        # maybe symbol IS the cstring; check relocation target == va
        print(f"  {name}: @0x{va:x} not a CFString (raw: {RAW[va2off(va):va2off(va)+60]!r})")

# slots: relocations whose target is one of these CFString VAs
want_targets = {va for va, _ in sym_cfstr.values()}
# also the plain cstring-backed cfstrings: find via string content
EXTRA_STRS = ("FactoryActivation", "DisableHactivation", "FactoryActivated",
              "hactivationEnabled")
# build cfstring index: scan __DATA for objects pointing at these cstrings
cfstr_index = {}
for vm, doff, dsz in ((0x1003d0000, 0x3d0000, 0x2c000), (0x1003fc000, 0x3fc000, 0x8000)):
    for o in range(doff, doff + dsz - 32, 8):
        q = struct.unpack_from("<QQQQ", RAW, o)
        if q[1] == 0x7c8:
            s_off = q[2] & 0x7FFFFFFFFFF
            if 0 <= s_off < len(RAW):
                e = RAW.find(b"\x00", s_off)
                s = RAW[s_off:e]
                if s in [x.encode() for x in EXTRA_STRS]:
                    cfstr_va = vm + (o - doff)
                    cfstr_index[s.decode()] = cfstr_va
                    print(f"cfstring {s.decode()!r} @ 0x{cfstr_va:x}")

want_targets |= set(cfstr_index.values())

# slots
slots = {}
for slot, tgt in REL.items():
    if tgt in want_targets:
        slots[slot] = tgt

print("\n== slots ==")
for s in sorted(slots):
    print(f"  slot 0x{s:x} -> 0x{slots[s]:x}")

# code xrefs to slots (adrp+add/ldr like ma_optmap)
TEXT_VA = 0x100000000
slotset = set(slots)
pending = {}
hits = {}
for off4 in range(0, 0x3fc000, 4):
    w = struct.unpack_from("<I", RAW, off4)[0]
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
            if va in slotset:
                hits.setdefault(va, []).append((pc, "add"))
            pending[rd] = va
        continue
    op = w & 0xFFC00000
    if op in (0xF9400000, 0xB9400000):
        rn = (w >> 5) & 31
        if rn in pending:
            is64 = op == 0xF9400000
            va = pending[rn] + (((w >> 10) & 0xFFF) * (8 if is64 else 4))
            if va in slotset:
                hits.setdefault(va, []).append((pc, "ldr"))

# symbol context
syms.sort()
addrs = [a for a, _ in syms]


def containing(va):
    i = bisect.bisect_right(addrs, va) - 1
    if i < 0:
        return None, 0
    a, n = syms[i]
    return n, va - a


REV = {}
for slot, tgt in slots.items():
    for nm, (cva, s) in sym_cfstr.items():
        if cva == tgt:
            REV[slot] = nm
    for s2, cva2 in cfstr_index.items():
        if cva2 == tgt:
            REV[slot] = s2

print("\n== code xrefs ==")
for slot in sorted(hits):
    label = REV.get(slot, hex(slot))
    print(f"\n[{label}] slot 0x{slot:x}")
    for pc, kind in hits[slot]:
        fn, delta = containing(pc)
        print(f"  0x{pc:x} {kind}  {fn}+{delta:x}" if fn else f"  0x{pc:x} {kind}  ?")
