"""(1) find every branch/cbz/cbnz/tbz/tbnz target == 0x10001dc64 or in
    0x10001dc04..0x10001dc68 (the two early deny blocks);
(2) full disasm 0x10001dbec..0x10001dc80 with resolved strings;
(3) identify which attr check guards site 2 (look backwards from 0x10001dc64
    for the nearest has_attr call and its w3)."""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=300):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def cfstr(cva):
    try:
        ptr = dec(qword(cva + 16)); ln = qword(cva + 24)
        if 0 < ln < 600:
            s = read_cstr(ptr, int(ln))
            if s and all(32 <= ord(c) < 127 for c in s): return s
    except Exception: pass
    return ""

def stub(va):
    try:
        n = m.stub_name(va)
        if n: return n
    except Exception: pass
    return None

# (1) branch xrefs
targets = set(range(0x10001DBEC, 0x10001DC80, 4))
print("=== branches into 0x10001dbec..0x10001dc80 ===")
for off in range(0, min(0xC0000, len(data) - 3), 4):
    w = struct.unpack_from("<I", data, off)[0]
    pc = TEXT + off
    tgt = None
    kind = None
    if (w & 0xFC000000) == 0x14000000:          # B
        imm = w & 0x3FFFFFF
        if imm & 0x2000000: imm -= 0x4000000
        tgt = pc + (imm << 2); kind = "b"
    elif (w & 0xFC000000) == 0x54000000:        # B.cond
        imm = ((w >> 5) & 0x7FFFF)
        if imm & 0x40000: imm -= 0x80000
        tgt = pc + (imm << 2); kind = "b.cond"
    elif (w & 0xFF000010) == 0x54000000:
        imm = ((w >> 5) & 0x7FFFF)
        if imm & 0x40000: imm -= 0x80000
        tgt = pc + (imm << 2); kind = "bc"
    elif (w & 0xFF000000) in (0x34000000, 0x35000000, 0x36000000, 0x37000000,
                              0xB4000000, 0xB5000000, 0xB6000000, 0xB7000000):
        imm = ((w >> 5) & 0x7FFFF)
        if imm & 0x40000: imm -= 0x80000
        tgt = pc + (imm << 2); kind = "cb/tb"
    if tgt in targets and pc < 0x10001DC80:
        print(f"  {pc:#x}  {kind} -> {tgt:#x}")

# (2) full disasm of the early deny region
print("\n=== 0x10001dbec..0x10001dc80 ===")
regs = {}
off0 = m.vm_to_off(0x10001DBEC)
for insn in md.disasm(data[off0:off0 + 0x94], 0x10001DBEC):
    ann = ""
    p = insn.op_str.split(", ")
    if insn.mnemonic == "adrp":
        try: regs[p[0]] = int(p[1].lstrip("#"), 16)
        except Exception: pass
    elif insn.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and p[2].startswith("#"):
        try:
            base = regs.get(p[1])
            if base is not None:
                imm = p[2][1:]
                v = base + (int(imm, 16) if imm[:2] == "0x" else int(imm))
                regs[p[0]] = v
                s = cfstr(v) or read_cstr(v)
                if s: ann = f"  ; {s!r}"
        except Exception: pass
    elif insn.mnemonic == "bl":
        try:
            nm = stub(int(insn.op_str.lstrip("#"), 16))
            if nm: ann = f"  ; {nm}"
        except Exception: pass
    mark = " <<<<" if insn.mnemonic in ("b", "b.eq", "b.ne", "cbz", "cbnz", "tbz", "tbnz") else ""
    print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}{mark}")

# (3) nearest has_attr before site 2, scanning a wider window
print("\n=== nearest has_attr calls before 0x10001dc64 (w3 type) ===")
for off in range(m.vm_to_off(0x10001DC64), m.vm_to_off(0x10001DB00), -4):
    w = struct.unpack_from("<I", data, off)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000: imm -= 0x4000000
        pc = TEXT + off
        if pc + (imm << 2) in (0x10000EDF8, 0x10000E240):
            # find w3 within previous 12 insns
            ty = None
            for k in range(1, 14):
                wk = struct.unpack_from("<I", data, off - 4 * k)[0]
                if (wk & 0xFF800000) == 0x52800000 and (wk & 0x1F) == 3:
                    ty = (wk >> 5) & 0xFFFF
                    break
            print(f"  {pc:#x}  has_attr type={ty}")
            if pc < 0x10001DB40: break
