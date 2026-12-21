"""gate13 — options provenance for the two callers of 0x100324014.

Live contradiction (record_craft2 case 1): explicit factory=False + QA=False
+ no AccountTokenCertificate still produced the ROOT-path signature error
instead of line 0xde. Either the caller rebuilds/overrides the options dict,
or x21 at the call is not the payload dict.

Q1 caller1's UseFactoryCertificates read @0x1002fd160 context (does it BUILD x23?)
Q2 caller1 error block after call (0x1002ff6bc) -> wrapper desc
Q3 caller2 error block after call (0x100325720) -> wrapper desc
Q4 every write to x21 in 0x100324c00-0x100325700 (caller2's options provenance)
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def off_to_vm(off):
    for s in m.segments:
        fo, fs, va = s.get("fileoff"), s.get("filesize"), s.get("vmaddr")
        if fo is None or fs is None or va is None:
            continue
        if fo <= off < fo + fs:
            return va + (off - fo)
    return None

def read_cstr(va, limit=120):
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

def read_desc(va):
    s = read_cstr(va, 110)
    if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
        return s
    for off_in_struct in (16, 8, 0):
        p = dec(qword(va + off_in_struct))
        if p:
            s2 = read_cstr(p, 110)
            if s2 and len(s2) > 3 and all(32 <= ord(c) < 127 for c in s2):
                return f"[struct+{off_in_struct}] {s2}"
    return f"<unreadable: {s!r}>"

def window(start, end, title, only=None):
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
        elif ins.mnemonic in ("ldr", "ldur") and "[" in ins.op_str:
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
                    # CFString struct deref for desc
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
        if only and not any(t in ins.op_str for t in only) and ins.mnemonic not in ("bl",):
            continue
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

window(0x1002FD100, 0x1002FD240, "Q1 caller1 factory-option read (builds options?)")
window(0x1002FF690, 0x1002FF760, "Q2 caller1 error after call")
window(0x10032571C, 0x1003257C0, "Q3 caller2 error after call")

print("\n=== Q4 writes to x21 in 0x100324c00-0x100325700 ===")
o = m.vm_to_off(0x100324C00)
for ins in md.disasm(data[o:o + (0x100325700 - 0x100324C00)], 0x100324C00):
    p = [x.strip() for x in ins.op_str.split(",")]
    if p and p[0] == "x21":
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}")
