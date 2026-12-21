"""gate18 — (a) every test of w23 (UseCommittedUIK) inside
   _verify_activation_record_certificates 0x100324014-0x100324e00
   (b) line-0x159 error desc: CFString struct at 0x1003ef408 -> text
   (c) BL callers of load_and_validate_activation_record @0x1002efdd8
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone
import fixups as F

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def read_cstr(va, limit=140):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def qword(va):
    try:
        return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception:
        return 0

def dec(v):
    if (v >> 62) & 1:
        return None
    return (v & 0xFFFFFFFF) | 0x100000000

def resolve_slot(va):
    pv = dec(qword(va))
    if not pv:
        return None
    best = None
    for i in range(4):
        s = read_cstr(dec(qword(pv + i * 8)) or 0, 90)
        if s and len(s) >= 2 and (best is None or len(s) > len(best)):
            best = s
    return best

def window(start, end, title):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    o = m.vm_to_off(start)
    regs = {}
    for ins in md.disasm(data[o:o + (end - start)], start):
        p = [x.strip() for x in ins.op_str.split(",")]
        ann = ""
        if ins.mnemonic == "adrp":
            try:
                regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "adr":
            try:
                regs[p[0]] = int(p[1].lstrip("#"), 16)
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
            b = regs.get(p[1])
            if isinstance(b, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v = b + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v
                    if 0x1003D1000 <= v < 0x1003D4000:
                        nm = resolve_slot(v)
                        if nm:
                            ann = f"  ; slot '{nm}'"
                    else:
                        s = read_cstr(v, 80)
                        if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; str {s!r}"
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = None
        elif ins.mnemonic in ("ldr", "ldur", "str", "stur") and "[" in ins.op_str:
            try:
                rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
                inner = rest[1:-1] if rest.startswith("[") else ""
                if ", #" in inner:
                    b, i2 = inner.split(", #")
                    imm = int(i2, 16) if i2.startswith("0x") else int(i2)
                else:
                    b, imm = inner.strip().rstrip("]"), 0
                bv = regs.get(b.strip())
                if isinstance(bv, int):
                    tgt = bv + imm
                    if 0x1003D1000 <= tgt < 0x1003D4000:
                        nm = resolve_slot(tgt)
                        if nm:
                            ann = f"  ; slot '{nm}'"
                    pv = dec(qword(tgt))
                    if pv:
                        s = read_cstr(pv, 80)
                        if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; = {s!r}"
            except Exception:
                pass
        elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            try:
                n = m.stub_name(int(ins.op_str.lstrip("#"), 16))
                if isinstance(n, str):
                    ann = f"  ; {n}"
            except Exception:
                pass
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

text = None
for s in m.segments:
    if (s.get("vmaddr") or 0) >= 0x100000000 and s.get("filesize"):
        text = s
        break
t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
blob = data[t_fo:t_fo + t_sz]

# (a) tests of w23 in the cert verifier (after prologue, before end ~0x100324e00)
print("## (a) w23 tests in 0x100324100-0x100324e00")
o = m.vm_to_off(0x100324100)
for ins in md.disasm(data[o:o + (0x100324E00 - 0x100324100)], 0x100324100):
    if ins.mnemonic in ("tbz", "tbnz", "cbz", "cbnz") and ins.op_str.startswith(("w23", "x23")):
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}")

# (b) line 0x159 desc
print("\n## (b) line-0x159 error desc (CFString @0x1003ef408)")
s = F.cfstring_at(0x1003EF408)
print("  cfstring_at(0x1003ef408) =", repr(s))
# also try neighbors
for va in (0x1003EF3F8, 0x1003EF400, 0x1003EF410, 0x1003EF418):
    s = F.cfstring_at(va)
    if s:
        print(f"  {va:#x} = {s!r}")

# (c) callers of load_and_validate @0x1002efdd8
print("\n## (c) BL callers of 0x1002efdd8")
callers = []
for off in range(0, len(blob) - 4, 4):
    w = struct.unpack_from("<I", blob, off)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm26 = w & 0x3FFFFFF
        if imm26 & (1 << 25):
            imm26 -= (1 << 26)
        tgt = t_va + off + (imm26 << 2)
        if tgt == 0x1002EFDD8:
            callers.append(t_va + off)
for c in callers:
    print(f"  caller {c:#x}")
for c in callers:
    window(max(c - 0x50, t_va), c + 0x20, f"caller context {c:#x}")
