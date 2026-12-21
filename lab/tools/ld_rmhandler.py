"""Find handle_remove_value: refs to cstring 0x10009ffa8 (fileoff 0x9ffa8),
walk back to pacibsp, disasm the function with annotation."""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd")
m = M.MachO(str(BIN)); data = m.data
TEXT = 0x100000000
TARGET = 0x10009FFA8
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
def dec(v): return (v & 0xFFFFFFFF) | TEXT
def read_cstr(va, limit=160):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""
def cfstr(cva):
    try:
        sva = dec(qword(cva))
        _a, _b, ptr, _c = struct.unpack_from("<QQQQ", data, m.vm_to_off(sva))
        return read_cstr(dec(ptr))
    except Exception:
        return ""

def adrp_page(w, pc):
    if (w & 0x9F000000) != 0x90000000:
        return None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20): imm -= (1 << 21)
    return (pc & ~0xFFF) + (imm << 12)

# find add x?, x?, #0xfa8 preceded by adrp to TARGET's page
refs = []
for off in range(0, 0xB6000 - 7, 4):
    w = struct.unpack_from("<I", data, off)[0]
    if (w & 0xFFC00000) == 0x91000000 and ((w >> 10) & 0xFFF) == 0xFA8:
        pc = TEXT + off
        w2 = struct.unpack_from("<I", data, off - 4)[0]
        pg = adrp_page(w2, pc - 4)
        if pg == (TARGET & ~0xFFF):
            refs.append(pc)
print("refs to 0x%x: %s" % (TARGET, [hex(r) for r in refs]))

def fn_start(addr):
    p = addr
    while p > addr - 0x1000:
        if struct.unpack_from("<I", data, m.vm_to_off(p))[0] == 0xD503237F:
            return p
        p -= 4
    return None

def disasm(start, end, title):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    regs = {}
    for insn in md.disasm(data[m.vm_to_off(start):m.vm_to_off(end)], start):
        ann = ""
        p = insn.op_str.split(", ")
        if insn.mnemonic == "adrp":
            try: regs[p[0]] = int(p[1].lstrip("#"), 16)
            except Exception: pass
        elif insn.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and p[2].startswith("#"):
            try:
                b = regs.get(p[1])
                if b is not None:
                    im = p[2][1:]
                    regs[p[0]] = b + (int(im, 16) if im[:2] == "0x" else int(im))
            except Exception: pass
        elif insn.mnemonic in ("ldr", "ldur") and "[" in insn.op_str:
            try:
                dst = p[0]
                mem = insn.op_str[insn.op_str.index("[") + 1:insn.op_str.index("]")]
                if ", #" in mem:
                    rn, is_ = mem.split(", #")
                    b = regs.get(rn)
                    if b is not None:
                        im = int(is_, 16) if is_[:2] == "0x" else int(is_)
                        addr2 = b + im
                        ann = f"  ; [{addr2:#x}]"
                        s = cfstr(addr2)
                        if s: ann += f" = {s!r}"
                else:
                    b = regs.get(mem.strip())
                    if b is not None:
                        ann = f"  ; [{b:#x}]"
                        s = cfstr(b)
                        if s: ann += f" = {s!r}"
                regs[dst] = None
            except Exception: pass
        elif insn.mnemonic == "bl":
            t = insn.op_str
            try:
                tv = int(t.lstrip("#"), 16)
                if 0x100093CF8 <= tv < 0x100095B00:
                    nm = m.stub_name(tv)
                    if nm: ann = f"  ; {nm}"
            except Exception: pass
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}")

seen = set()
for r in refs:
    st = fn_start(r)
    if st and st not in seen:
        seen.add(st)
        print(f"\nref {r:#x} in fn starting {st:#x}")
        disasm(st, st + 0x1A0, "handle_remove_value?")
# also disasm around each ref site itself
for r in refs[:3]:
    disasm(r - 0x30, r + 0x50, f"ref-site {r:#x}")
