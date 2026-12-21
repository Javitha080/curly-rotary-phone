"""gate24 — (a) copyRootCertificate jump table 0x100006580: id(1..15)->cert VA
   (b) handle_activate: 0x1002fce48-0x1002fd100 (x26/x27 origin, dict build)
       and false/missing branches 0x1002fd348-0x1002fd400
   (c) function containing 0x1002f4180 (load_and_validate caller) + funcname
   (d) _verify_activation_record 0x100325068-0x1003256fc: option injections
       (setObject:forKeyedSubscript / str to options)
   (e) 'with factory certificates' CFString struct -> referencing function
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

# ---------- (a) jump table ----------
print("## (a) copyRootCertificate jump table (base 0x100311298, table at 0x100006580)")
# cert PEM vas for mapping
PEM_VAS = [0x100353920,0x100353c0c,0x10035404c,0x10035452c,0x100354870,0x100354b9c,
           0x100355954,0x100355e70,0x1003566a8,0x100356990,0x100356df0,0x100357140,
           0x100358135,0x1003586d4,0x100358b50,0x100358ec8,0x1003591e0,0x100359430,
           0x1003596c0,0x1003599d8,0x100359e4b,0x10035a32c,0x10035a650,0x10035a8e4,
           0x10035b66e,0x10035bb64]
def nearest_pem(va):
    best = None
    for p in PEM_VAS:
        if p <= va and (best is None or p > best):
            best = p
    return best
table_va = 0x100006580
for i in range(15):
    off = m.vm_to_off(table_va + i * 4)
    rel = struct.unpack_from("<i", data, off)[0]
    target = 0x100311298 + rel
    print(f"  id={i+1:#x}({i+1}) -> {target:#x}  (near PEM {nearest_pem(target) and hex(nearest_pem(target))})")

# ---------- (b) handle_activate origin + false branches ----------
window(0x1002FCE48, 0x1002FD100, "(b1) handle_activate start -> options build")
window(0x1002FD348, 0x1002FD400, "(b2) UseFactoryCertificates false/missing branches")

# ---------- (c) fn containing 0x1002f4180 ----------
print("\n## (c) function containing 0x1002f4180")
o = m.vm_to_off(0x1002F3A00)
insns = list(md.disasm(data[o:o + (0x1002F4400 - 0x1002F3A00)], 0x1002F3A00))
fn_start = None
for ins in insns:
    if ins.mnemonic == "stp" and "x29, x30" in ins.op_str and "[sp" in ins.op_str:
        fn_start = ins.address
    if ins.address >= 0x1002F4180:
        break
print(f"  prologue before 0x1002f4180: {fn_start and hex(fn_start)}")
# funcname from make_errors in a wide window around it
o2 = m.vm_to_off(0x1002F3000)
insns2 = list(md.disasm(data[o2:o2 + (0x1002F5000 - 0x1002F3000)], 0x1002F3000))
for i, ins in enumerate(insns2):
    if ins.mnemonic == "bl" and "#0x100321bf8" in ins.op_str:
        funcname, line = "?", "?"
        for j in range(max(0, i - 10), i):
            a = insns2[j]
            if a.mnemonic == "adrp" and a.op_str.startswith("x0, "):
                base = int(a.op_str.split(", ")[1].lstrip("#"), 16)
                for k in range(j + 1, i):
                    b2 = insns2[k]
                    if b2.mnemonic == "add" and b2.op_str.startswith("x0, x0, #"):
                        imm = b2.op_str.split("#")[1]
                        v = base + (int(imm, 16) if imm.startswith("0x") else int(imm))
                        s = read_cstr(v, 60)
                        if s:
                            funcname = s
            if a.mnemonic == "mov" and a.op_str.startswith("w1, #"):
                line = a.op_str.split("#")[1]
        if ins.address >= 0x1002F4000 and ins.address <= 0x1002F4400:
            print(f"  make_error @{ins.address:#x} funcname={funcname!r} line={line}")

# ---------- (d) option injections in _verify_activation_record ----------
print("\n## (d) setObject:forKeyedSubscript / str-to-options in _verify_activation_record 0x100325068-0x1003256fc")
o = m.vm_to_off(0x100325068)
insns = list(md.disasm(data[o:o + (0x1003256FC - 0x100325068)], 0x100325068))
for i, ins in enumerate(insns):
    if "setObject:forKeyedSubscript" in ins.op_str or (ins.mnemonic == "bl" and "0x100351ea0" in ins.op_str):
        # show preceding adrp/add for key/object
        ctx = []
        for j in range(max(0, i - 8), i):
            a = insns[j]
            if a.mnemonic in ("adrp", "add", "ldr") and any(r in a.op_str for r in ("x2", "x3")):
                ctx.append(f"{a.address:#x} {a.mnemonic} {a.op_str}")
        print(f"  {ins.address:#x} setObject  ctx: {' | '.join(ctx[-4:])}")
    if ins.mnemonic == "bl" and "0x100351ea0" not in ins.op_str and "setObject" in ins.op_str:
        print(f"  {ins.address:#x} {ins.mnemonic} {ins.op_str}")

# ---------- (e) 'with factory certificates' string ----------
print("\n## (e) 'with factory certificates' refs")
needle = b"with factory certificates"
idx = data.find(needle)
str_va = None
for s in m.segments:
    if s.get("filesize") and s["fileoff"] <= idx < s["fileoff"] + s["filesize"]:
        str_va = s["vmaddr"] + (idx - s["fileoff"])
        break
print(f"  string va={str_va and hex(str_va)}")
# find CFString struct: pointer to str_va (or str_va-8 for len-prefixed? objc cfstring has ptr+length)
target_q = struct.pack("<Q", str_va)
pos = 0
cf_va = None
while True:
    p = data.find(target_q, pos)
    if p < 0:
        break
    va = None
    for s in m.segments:
        if s.get("filesize") and s["fileoff"] <= p < s["fileoff"] + s["filesize"]:
            va = s["vmaddr"] + (p - s["fileoff"])
            break
    print(f"  ptr found at {va and hex(va)}")
    if va and cf_va is None:
        cf_va = va
    pos = p + 1
# find adrp/add refs to cf struct va (page-aligned adrp + add imm)
if cf_va:
    page = cf_va & ~0xFFF
    imm = cf_va & 0xFFF
    text = None
    for s in m.segments:
        if (s.get("vmaddr") or 0) >= 0x100000000 and s.get("filesize"):
            text = s
            break
    t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
    blob = data[t_fo:t_fo + t_sz]
    print(f"  searching adrp->page {page:#x} + add #{imm:#x}")
    regs = {}
    insns = list(md.disasm(blob, t_va))
    hits = 0
    for ins in insns:
        if ins.mnemonic == "adrp":
            try:
                regs[ins.op_str.split(",")[0].strip()] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                pass
        elif ins.mnemonic == "add":
            p2 = [x.strip() for x in ins.op_str.split(",")]
            if len(p2) >= 3 and p2[1] in regs and p2[2].startswith("#"):
                try:
                    v = regs[p2[1]] + int(p2[2][1:], 16)
                except Exception:
                    continue
                if v == cf_va:
                    print(f"  REF at {ins.address:#x}  {ins.mnemonic} {ins.op_str}")
                    hits += 1
    print(f"  {hits} refs")
