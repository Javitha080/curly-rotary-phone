"""Find every adrp+add reference to the command slot table (page 0x1003d1000,
addends 0x1400-0x1648) across __TEXT. For each: slot VA, decoded name,
enclosing function, and the call within 10 insns (isEqualToString? dict access?).
This answers: are Copy*/Get* commands referenced by ANY code path besides
the 7-command chain in the main dispatcher?
"""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
data = open(BIN, "rb").read()
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

# symbols
ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
sym_list = []
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from("<II", data, off)
    if cmd == 0x2:
        symoff, nsyms, stroff, strsize = struct.unpack_from("<IIII", data, off + 8)
        strs = data[stroff:stroff + strsize]
        for i in range(nsyms):
            so, type_, sect, desc, val = struct.unpack_from("<IBBHQ", data, symoff + i * 16)
            if val:
                end = strs.index(b"\x00", so)
                sym_list.append((val, strs[so:end].decode("utf-8", "replace")))
    off += cmdsize
sym_list.sort()

def func_at(va):
    best = ("?", 0)
    for v, n in sym_list:
        if v <= va:
            best = (n, va - v)
        else:
            break
    return best

def dec(raw):
    return (raw & 0xFFFFFFFFF) + 0x100000000

def cstr(va):
    o = va - 0x100000000
    if not (0 <= o < len(data) - 1):
        return None
    try:
        e = data.index(b"\x00", o)
        s = data[o:e]
        return s.decode("utf-8", "replace") if s else None
    except ValueError:
        return None

# slot -> name
slot_names = {}
for slot in range(0x1003d1400, 0x1003d1650, 8):
    o = slot - 0x100000000
    raw = struct.unpack_from("<Q", data, o)[0]
    sv = dec(raw)
    so = sv - 0x100000000
    if not (0 <= so < len(data) - 24):
        continue
    q2 = struct.unpack_from("<Q", data, so + 16)[0]
    s = cstr(dec(q2))
    if s and s.isprintable() and len(s) > 1:
        slot_names[slot] = s

# scan __TEXT
refs = []
for off_i in range(0, 0x3d0000 - 4, 4):
    w = struct.unpack_from("<I", data, off_i)[0]
    if (w & 0x9F000000) != 0x90000000:
        continue
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    pc = 0x100000000 + off_i
    page = (pc & ~0xFFF) + (imm << 12)
    if page != 0x1003d1000:
        continue
    rd = w & 0x1F
    w2 = struct.unpack_from("<I", data, off_i + 4)[0]
    if (w2 & 0xFFC00000) == 0x91000000:
        imm12 = (w2 >> 10) & 0xFFF
        rn = (w2 >> 5) & 0x1F
        rd2 = w2 & 0x1F
        if rn == rd and rd2 == rd:
            tgt = page + imm12
            if 0x1003d1400 <= tgt < 0x1003d1650:
                refs.append((tgt, pc))

# annotate each ref: enclosing fn + first bl in next 10 insns
ins_cache = {}
def get_insns(pc):
    key = pc & ~0xFFF
    if key not in ins_cache:
        ins_cache[key] = list(md.disasm(data[key - 0x100000000:key - 0x100000000 + 0x2000], key))
    return ins_cache[key]

sym_map = dict(sym_list)

print(f"total slot refs: {len(refs)}\n")
cur_fn = None
for slot, pc in sorted(refs, key=lambda t: t[1]):
    fn, delta = func_at(pc)
    call = ""
    lst = get_insns(pc)
    for ins in lst:
        if ins.address < pc:
            continue
        if ins.address > pc + 0x28:
            break
        if ins.mnemonic == "bl":
            try:
                tv = int(ins.op_str.lstrip("#"), 16)
                call = sym_map.get(tv, hex(tv))
            except ValueError:
                pass
            break
    name = slot_names.get(slot, "?")
    tag = f"{fn}+{delta:#x}"
    if tag != cur_fn:
        print(f"\n--- {tag} ---")
        cur_fn = tag
    print(f"    {pc:#x}: slot {slot:#x} {name:40s} -> {call}")
