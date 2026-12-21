"""1) Decode ALL command slots 0x1003d1500..0x1003d1640.
2) Find every adrp+add xref in __TEXT to each command's CFString struct.
3) For each xref: enclosing function (nearest symbol) + call within 8 insns.
Result: which commands are compared anywhere, and in which dispatcher.
"""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
data = open(BIN, "rb").read()
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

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
    best = None
    for v, n in sym_list:
        if v <= va:
            best = (v, n)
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

# --- 1) decode all slots
print("=== command slots ===")
commands = {}  # name -> (slot, cfstring_va)
for slot in range(0x1003d1500, 0x1003d1648, 8):
    o = slot - 0x100000000
    raw = struct.unpack_from("<Q", data, o)[0]
    sv = dec(raw)
    so = sv - 0x100000000
    if not (0 <= so < len(data) - 24):
        continue
    q2 = struct.unpack_from("<Q", data, so + 16)[0]
    s = cstr(dec(q2))
    if s and s.isprintable() and len(s) > 2:
        print(f"  {slot:#x}: {s!r}  cfstr={sv:#x}")
        commands[s] = (slot, sv)

# --- 2) scan __TEXT for adrp+add to each cfstring struct page
targets = {sv: name for name, (slot, sv) in commands.items()}
xrefs = []  # (name, pc)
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
    if page != 0x1003f4000:
        continue
    rd = w & 0x1F
    w2 = struct.unpack_from("<I", data, off_i + 4)[0]
    if (w2 & 0xFFC00000) == 0x91000000:
        imm12 = (w2 >> 10) & 0xFFF
        rn = (w2 >> 5) & 0x1F
        rd2 = w2 & 0x1F
        if rn == rd and rd2 == rd:
            tgt = page + imm12
            if tgt in targets:
                xrefs.append((targets[tgt], pc))

print("\n=== cfstring xrefs (command -> sites) ===")
insns_cache = {}
for name, pc in xrefs:
    fn = func_at(pc)
    # call within 8 insns
    call = ""
    key = pc & ~0xFFF
    if key not in insns_cache:
        insns_cache[key] = list(md.disasm(data[key - 0x100000000:key - 0x100000000 + 0x2000], key))
    lst = insns_cache[key]
    for ins in lst:
        if ins.address < pc:
            continue
        if ins.address > pc + 0x20:
            break
        if ins.mnemonic == "bl":
            try:
                tv = int(ins.op_str.lstrip("#"), 16)
                syms = [n for v, n in sym_list if v == tv]
                call = syms[0] if syms else hex(tv)
            except ValueError:
                pass
            break
    print(f"  {name:42s} @ {pc:#x}  fn={fn[1] if fn else '?'}+{pc - fn[0]:#x}  call={call}")
