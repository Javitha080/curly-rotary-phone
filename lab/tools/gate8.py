"""Gate decode round 8 — enum arithmetic, MGestalt keys, handleActivationInfo mapping.

H1 raw 0x100324A2C..0x100324A4C + hex bytes (settle mov w8,#1 vs #2)
H2 0x1003256D8..0x100325840 : cert-verify call + enum mapping in verify_activation_record
H3 resolve CFString pointers: 0x1003ed5c8, 0x1003ed608, 0x1003ed648, 0x1003ed048
    (these are adrp+add results in 0x1003ed000 page -> read as CFString struct: isa, ptr, len)
H4 handleActivationInfo body 0x1002e5f60..0x1002e6014 (request keys -> handle_activate args)
H5 read qword@0x1003fb190 and @0x1003fb198 (injected bool constants -> resolve)
H6 record-slot reads in verify_activation_record: resolve key ptrs 0x1003ed5c8/608/648/048
    are used as x2 for objectForKeyedSubscript on the RECORD -> those ARE record keys too.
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

# H1: hex + disasm of enum arithmetic
print("=== H1 enum arithmetic raw ===")
o = m.vm_to_off(0x100324A2C)
chunk = data[o:o + 0x24]
print("  hex:", chunk.hex())
for ins in md.disasm(chunk, 0x100324A2C):
    print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}")

# H3/H6: resolve the 4 gestalt/record key pointers in 0x1003ed000 page
print("\n=== H3 key strings @0x1003ed000 page ===")
for va in (0x1003ED5C8, 0x1003ED608, 0x1003ED648, 0x1003ED048):
    # these are loaded as adrp xN,#0x1003ed000; add xN,xN,#off -> xN = address OF the pointer? or of the string?
    # In the code: adrp x25, #0x1003ed000; add x25, x25, #0x5c8; mov x2, x25; bl copyAnswer:
    # copyAnswer: arg2 = key -> so x25 = pointer to CFString? or char*?
    # If char*: read_cstr(va). If CFString struct: ptr at va+8 (or +16 with isa).
    s = read_cstr(va, 120)
    print(f"  {va:#x} as cstr: {s!r}")
    # try CFString: [va]=isa, [va+8]=ptr, [va+16]=len
    p = dec(qword(va + 8))
    if p:
        s2 = read_cstr(p, 120)
        print(f"    CFString? ptr={p:#x} -> {s2!r} len={qword(va+16)}")
    p2 = dec(qword(va + 16))
    if p2:
        s3 = read_cstr(p2, 120)
        print(f"    alt +16 ptr={p2:#x} -> {s3!r}")

# H5: injected bool constants
print("\n=== H5 constants 0x1003fb190 / 0x1003fb198 ===")
for va in (0x1003FB190, 0x1003FB198, 0x1003FB240, 0x1003FB040, 0x1003FB138):
    v = qword(va)
    p = dec(v)
    info = f"raw={v:#x}"
    if p:
        s = read_cstr(p, 60)
        info += f" -> ptr {p:#x} {s!r}"
        # if it's an NSNumber/CFBoolean object, first qword = isa (class ptr)
        isa = dec(qword(p))
        if isa:
            s2 = read_cstr(isa, 60)
            info += f" isa={isa:#x} {s2!r}"
    print(f"  {va:#x}: {info}")

# H2: cert-verify enum mapping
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
        if not ann and ins.mnemonic in ("mov", "movz", "adrp", "add", "str", "stp", "ldr", "ldp", "ldur", "stur", "sub", "and", "orr", "eor") and "x" not in ins.op_str and "w" not in ins.op_str:
            pass
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

window(0x1003256D8, 0x100325840, "H2 cert-verify enum mapping")
window(0x1002E5F60, 0x1002E6020, "H4 handleActivationInfo body")
