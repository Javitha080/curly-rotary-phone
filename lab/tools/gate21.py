"""gate21 — (a) identify the -50's1024-bit modulus C9C90E49... in the pulled tree
   (fcrt.pem / hardware certs / trust anchors)
   (b) functions containing the other _verify_activation_record callers:
       fnA 0x10030aef4, fnB 0x10030cbb0 — funcname strings at their make_error
       sites, and their BL callers (which command reaches them?)
   (c) fnA option-dict values: what is x24 / the third value at0x10030af68
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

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

text = None
for s in m.segments:
    if (s.get("vmaddr") or 0) >= 0x100000000 and s.get("filesize"):
        text = s
        break
t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
blob = data[t_fo:t_fo + t_sz]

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
                    elif 0x1003FB000 <= v < 0x1003FC000:
                        nm = resolve_slot(v)
                        ann = f"  ; global {v:#x}" + (f" ({nm})" if nm else "")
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
                    if 0x1003FB000 <= tgt < 0x1003FC000:
                        nm = resolve_slot(tgt)
                        ann = f"  ; global {tgt:#x}" + (f" ({nm})" if nm else "")
                    elif 0x1003D1000 <= tgt < 0x1003D4000:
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

# (a) modulus search in pulled tree
print("## (a) modulus search in pulled tree")
mod = bytes.fromhex("C9C90E494A3458FEC900F4D65DE57211F789EC9526D5C5732F8854451FCAAFD3D1F31D60A6D2DAC5655C9E2FBD0FA7879A7F45C6699015745B2100ACE7FAA3E0F84564B0B773BEF0BE2FFC38BD84C1220EABD30D1E99B43F48E1FF47BC0312594BDF203DFCFA605E7C1F5FD58B9C9894CEF3B063DD5DA5224289006D37325D95")
root = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156")
hits = 0
for f in root.rglob("*"):
    if not f.is_file() or f.stat().st_size > 60_000_000:
        continue
    try:
        b = f.read_bytes()
    except Exception:
        continue
    if mod in b:
        print(f"  FOUND in {f}")
        hits += 1
    else:
        # also search first half (modulus may be stored big-endian split / PEM-hex)
        if mod[:32] in b:
            print(f"  partial(mod[:32]) in {f}")
            hits += 1
if not hits:
    print("  not found in pulled tree")

# (b) make_error sites in fnA/fnB -> funcname strings; BL callers
def scan_make_errors(start, end, label):
    print(f"\n## make_error sites in {label} {start:#x}-{end:#x}")
    o = m.vm_to_off(start)
    insns = list(md.disasm(data[o:o + (end - start)], start))
    for i, ins in enumerate(insns):
        if ins.mnemonic == "bl" and "#0x100321bf8" in ins.op_str:
            # look back for adrp/add x0 (funcname) and mov w1 (line)
            funcname, line = "?", "?"
            for j in range(max(0, i - 8), i):
                a = insns[j]
                p = [x.strip() for x in a.op_str.split(",")]
                if a.mnemonic == "adrp" and p[0] == "x0":
                    base = int(a.op_str.split(", ")[1].lstrip("#"), 16)
                    for k in range(j + 1, i):
                        b2 = insns[k]
                        if b2.mnemonic == "add" and b2.op_str.startswith("x0, x0, #"):
                            imm = b2.op_str.split("#")[1]
                            v = base + (int(imm, 16) if imm.startswith("0x") else int(imm))
                            s = read_cstr(v, 60)
                            if s:
                                funcname = s
                if a.mnemonic == "mov" and p[0] == "w1" and p[1].startswith("#"):
                    line = p[1]
            print(f"  {ins.address:#x} funcname={funcname!r} line={line}")

scan_make_errors(0x10030AEF4, 0x10030B400, "fnA")
scan_make_errors(0x10030CBB0, 0x10030D600, "fnB")

print("\n## BL callers of fnA 0x10030aef4 / fnB 0x10030cbb0")
for target in (0x10030AEF4, 0x10030CBB0):
    for off in range(0, len(blob) - 4, 4):
        w = struct.unpack_from("<I", blob, off)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm26 = w & 0x3FFFFFF
            if imm26 & (1 << 25):
                imm26 -= (1 << 26)
            tgt = t_va + off + (imm26 << 2)
            if tgt == target:
                print(f"  {target:#x} <- caller {t_va + off:#x}")

# (c) fnA option dict: full window 0x10030af18-0x10030afc0
window(0x10030AF18, 0x10030AFC4, "c: fnA options build")
