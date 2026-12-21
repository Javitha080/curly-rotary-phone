import struct as st, bisect, sys

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
RAW = open(BIN, "rb").read()

ncmds = st.unpack_from("<I", RAW, 16)[0]
o = 32
symtab = None
for _ in range(ncmds):
    cmd, sz = st.unpack_from("<II", RAW, o)
    if cmd == 2:
        symtab = st.unpack_from("<IIII", RAW, o + 8)
    o += sz
symoff, nsyms, stroff, _ = symtab
SYMS = []
for i in range(nsyms):
    strx, nt, ns, nd, nv = st.unpack_from("<IBBHQ", RAW, symoff + i * 16)
    if nv == 0:
        continue
    e = RAW.find(b"\x00", stroff + strx)
    SYMS.append((nv, RAW[stroff + strx:e].decode("utf-8", "replace")))
SYMS.sort()
ADDRS = [a for a, _ in SYMS]


def nearest(va):
    i = bisect.bisect_right(ADDRS, va) - 1
    if i < 0:
        return "?"
    a, n = SYMS[i]
    return f"{n}+{va-a:#x}" if va - a else n


taddr = tsize = toff = None
o = 32
for _ in range(ncmds):
    cmd, sz = st.unpack_from("<II", RAW, o)
    if cmd == 0x19:
        seg = RAW[o + 8:o + 24].split(b"\x00")[0].decode()
        nsects = st.unpack_from("<I", RAW, o + 64)[0]
        so = o + 72
        for _s in range(nsects):
            sect = RAW[so:so + 16].split(b"\x00")[0].decode()
            addr, size = st.unpack_from("<QQ", RAW, so + 32)
            off = st.unpack_from("<I", RAW, so + 48)[0]
            if seg == "__TEXT" and sect == "__text":
                taddr, tsize, toff = addr, size, off
            so += 80
    o += sz

import capstone
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

code = RAW[toff:toff + tsize]
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = True
md.skipdata = True


def decode_adrp(w):
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= 1 << 21
    return imm


# --- resolve selref for lockdownDidReceiveActivationRecord: ---
stub = 0x100351260
w1 = st.unpack_from("<I", RAW, toff + (stub - taddr))[0]
w2 = st.unpack_from("<I", RAW, toff + (stub - taddr) + 4)[0]
page = (stub & ~0xFFF) + (decode_adrp(w1) << 12)
selref = page + ((w2 >> 10) & 0xFFF)
print(f"selref lockdownDidReceiveActivationRecord: = {selref:#x}")

# find who loads this selref (adrp/add/ldr pattern referencing selref page)
hits_sel = []
for ins in md.disasm(code, taddr):
    if ins.mnemonic in ("ldr",) and "x1" in ins.op_str and f"{selref:#x}" in ins.op_str:
        hits_sel.append(ins.address)
print(f"direct ldr sites for selref: {[hex(a) for a in hits_sel]}")

# --- bl xrefs ---
TARGETS = {
    0x100351260: "objc_msgSend$lockdownDidReceiveActivationRecord:",
    0x100001c88: "-copyActivationRecordWithCompletionBlock:",
    0x1003213fc: "_getSessionActivationRecordFromData",
    0x1003215d0: "_getActivationRecordFromData",
}
hits = {v: [] for v in TARGETS.values()}
for ins in md.disasm(code, taddr):
    if ins.mnemonic == "bl":
        try:
            imm = int(ins.op_str.lstrip("#"), 0)
        except Exception:
            continue
        if imm in TARGETS:
            hits[TARGETS[imm]].append(ins.address)

for k, v in hits.items():
    print(f"== callers of {k} ({len(v)}) ==")
    for a in v:
        print(f"  {a:#x}  {nearest(a)}")
