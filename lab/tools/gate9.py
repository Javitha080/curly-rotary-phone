"""Gate decode round 9 — request payload shape for the live activation-record test.

G1 resolve bl @0x1002e5f60 -> handleActivationInfo:withCompletionBlock: impl
   then dump impl start (walk back to pacibsp): which request keys feed x19/x24
G2 handle_activate 0x1002fce90..0x1002fceb0 : record extraction from arg1 (x21)
G3 raw 0x100325138..0x1003252f0 : options reads + token + randomness (direction!)
G4 raw 0x100325440..0x100325484 : the gap (randomness gestalt compare?)
G5 raw 0x100323ea0..0x100324010 : _extract_account_token core (token keys read)
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def qword(va):
    try:
        return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception:
        return 0

def dec(v):
    if (v >> 62) & 1:
        return None
    return (v & 0xFFFFFFFF) | 0x100000000

def read_cstr(va, limit=140):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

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

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

def bl_target(va):
    w = struct.unpack_from("<I", data, m.vm_to_off(va))[0]
    if (w & 0xFC000000) != 0x94000000:
        return None
    imm = w & 0x3FFFFFF
    if imm & 0x2000000:
        imm -= 0x4000000
    return va + (imm << 2)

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
        elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
            b = regs.get(p[1])
            if isinstance(b, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v = b + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v
                    if 0x1003D1000 <= v < 0x1003D3000:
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
                    if 0x1003D1000 <= tgt < 0x1003D3000:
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
            nm = stub(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

# G1: dispatcher bl target = method impl
t = bl_target(0x1002E5F60)
print(f"G1: bl @0x1002e5f60 -> {t:#x}" if t else "G1: not a bl")
if t:
    # walk back to pacibsp
    o = m.vm_to_off(t - 0x400)
    start = t - 0x400
    found = None
    for ins in md.disasm(data[o:o + 0x400], start):
        if ins.mnemonic == "pacibsp" and ins.address < t:
            found = ins.address
    if found:
        print(f"   fn start: {found:#x}")
        window(found, found + 0x150, "G1 handleActivationInfo impl start")
    else:
        window(t, t + 0x150, "G1 handleActivationInfo impl (no pacibsp found)")

window(0x1002FCE90, 0x1002FCEB4, "G2 handle_activate record extraction")
window(0x100325138, 0x1003252F0, "G3 options/token/randomness")
window(0x100325440, 0x100325484, "G4 gap: randomness gestalt?")
window(0x100323EA0, 0x100324010, "G5 extract_account_token core")
