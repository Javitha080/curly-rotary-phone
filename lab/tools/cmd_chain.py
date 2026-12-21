"""Enumerate the dispatcher's command chain: every adrp+add to a slot
(0x1003d1400-0x1003d1700) inside 0x1002e55c0..0x1002e6548, the call that
follows within 6 instructions, and the decoded command-name string for each
slot. Also do the same for error-site-2 function 0x1002ed268..0x1002ed900.
"""
import struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
data = open(BIN, "rb").read()
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

# symbols
ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
sym_va = {}
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from("<II", data, off)
    if cmd == 0x2:
        symoff, nsyms, stroff, strsize = struct.unpack_from("<IIII", data, off + 8)
        strs = data[stroff:stroff + strsize]
        for i in range(nsyms):
            so, type_, sect, desc, val = struct.unpack_from("<IBBHQ", data, symoff + i * 16)
            if val:
                end = strs.index(b"\x00", so)
                sym_va.setdefault(val, strs[so:end].decode("utf-8", "replace"))
    off += cmdsize

def read_cstr(va):
    o = va - 0x100000000
    if not (0 <= o < len(data) - 1):
        return None
    try:
        e = data.index(b"\x00", o)
        return data[o:e].decode("utf-8", "replace")
    except ValueError:
        return None

def decode_ptr(raw):
    return (raw & 0xFFFFFFFFF) + 0x100000000

def slot_name(slot_va):
    """slot holds encoded ptr -> CFString struct -> +8 encoded ptr -> cstring"""
    o = slot_va - 0x100000000
    if not (0 <= o < len(data) - 8):
        return "?"
    raw = struct.unpack_from("<Q", data, o)[0]
    sv = decode_ptr(raw)
    so = sv - 0x100000000
    if not (0 <= so < len(data) - 16):
        return f"<undecodable {raw:#x}>"
    # CFString: [0]=isa [8]=ptr [16]=len
    cptr_raw = struct.unpack_from("<Q", data, so + 8)[0]
    cstr_va = decode_ptr(cptr_raw)
    s = read_cstr(cstr_va)
    if s and s.isprintable():
        return s
    # maybe slot directly holds cstring ptr
    s2 = read_cstr(sv)
    return s2 or f"<struct {sv:#x}>"

def scan_chain(start, end, label):
    print(f"\n########## {label} {start:#x}-{end:#x} ##########")
    insns = list(md.disasm(data[start - 0x100000000:end - 0x100000000], start))
    idx = {ins.address: i for i, ins in enumerate(insns)}
    for i, ins in enumerate(insns):
        if ins.mnemonic != "adrp":
            continue
        # adrp xN, #0x1003d1000
        if not ins.op_str.startswith("x") and not ins.op_str.startswith("w"):
            continue
        reg, _, tgt = ins.op_str.partition(", #")
        try:
            page = int(tgt, 16)
        except ValueError:
            continue
        if page != 0x1003d1000:
            continue
        # next must be add xN, xN, #imm
        if i + 1 >= len(insns):
            continue
        n1 = insns[i + 1]
        if n1.mnemonic != "add":
            continue
        try:
            imm = int(n1.op_str.split(", #")[-1], 16)
        except ValueError:
            continue
        slot = page + imm
        if not (0x1003d1400 <= slot < 0x1003d1700):
            continue
        # look ahead for first bl within 8 insns
        call = ""
        for j in range(i + 2, min(i + 10, len(insns))):
            if insns[j].mnemonic == "bl":
                t = insns[j].op_str.lstrip("#")
                try:
                    tv = int(t, 16)
                except ValueError:
                    break
                call = sym_va.get(tv, "")
                break
        print(f"  {ins.address:#x}: slot {slot:#x} = {slot_name(slot)!r}  -> {call}")

scan_chain(0x1002e55c0, 0x1002e6548, "dispatcher")
scan_chain(0x1002ed268, 0x1002ed900, "error-site-2")
