import struct as st, bisect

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

# map addresses of interest inside _handle_activate (0x1002fce30 .. 0x1002fef74)
HA_START, HA_END = 0x1002fce30, 0x1002fef74
TARGETS = {
    0x100325068: "_verify_activation_record",
    0x1002fec44: "_store_activation_record",
    0x1002f0120: "_send_activation_record_to_mc",
}
sites = {v: [] for v in TARGETS.values()}
branches = []  # conditional branches in range that target outside or long jumps
for ins in md.disasm(code, taddr):
    a = ins.address
    if not (HA_START <= a < HA_END):
        continue
    if ins.mnemonic == "bl":
        try:
            imm = int(ins.op_str.lstrip("#"), 0)
        except Exception:
            continue
        if imm in TARGETS:
            sites[TARGETS[imm]].append(a)
    if ins.mnemonic in ("b", "b.eq", "b.ne", "b.hs", "b.lo", "b.hi", "b.ls", "b.ge", "b.lt", "b.gt", "b.le", "cbz", "cbnz", "tbz", "tbnz"):
        branches.append((a, ins.mnemonic, ins.op_str))

for k, v in sites.items():
    print(f"== {k} in _handle_activate ({len(v)}) ==")
    for a in v:
        print(f"  {a:#x}  (+{a-HA_START:#x})  {nearest(a)}")

# print branches whose target is >= store site or near it, to see reachability
store = 0x1002fe650
print("== branches targeting region around store (0x1002fe560-0x1002fe700) ==")
for a, m, op in branches:
    try:
        tgt = int(op.lstrip("#"), 0)
    except Exception:
        continue
    if 0x1002fe560 <= tgt <= 0x1002fe700:
        print(f"  {a:#x} ({m} {op})  {nearest(a)}")

# find all ret (ret / pacibsp boundaries) and error-style bls between first verify and store
first_verify = min(sites["_verify_activation_record"]) if sites["_verify_activation_record"] else None
print(f"first _verify_activation_record call: {first_verify:#x}" if first_verify else "no verify calls")

# list every bl target between first verify and store (the control between them)
if first_verify:
    print("== bls between first verify and store ==")
    for ins in md.disasm(code, taddr):
        if first_verify <= ins.address < store and ins.mnemonic == "bl":
            try:
                imm = int(ins.op_str.lstrip("#"), 0)
            except Exception:
                continue
            print(f"  {ins.address:#x} (+{ins.address-HA_START:#x}) -> {imm:#x} {nearest(imm)}")
