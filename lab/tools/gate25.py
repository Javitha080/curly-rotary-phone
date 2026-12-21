"""gate25 — route + error attribution
   (1) 'HandleActivationInfoRequest' string VA -> adrp/add refs -> dispatcher
       -> which handler function is called for it
   (2) gap dump 0x1002fd240-0x1002fd348 (third _verify_activation_record call
       at 0x1002fd304: its options setup)
   (3) factory/verify-fail error block 0x100324c48-0x100324d00 (line number)
   (4) load_and_validate attempt-2 region 0x1002f0044-0x1002f00e0: is x26
       reassigned before make_error(line=0x159) -> which error is wrapped
   (5) 'Failed to activate device.' string VA + adrp/add refs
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

def va_of(off):
    for s in m.segments:
        if s.get("filesize") and s["fileoff"] <= off < s["fileoff"] + s["filesize"]:
            return s["vmaddr"] + (off - s["fileoff"])
    return None

def find_string(needle: bytes):
    out = []
    pos = 0
    while True:
        p = data.find(needle, pos)
        if p < 0:
            break
        va = va_of(p)
        if va:
            out.append(va)
        pos = p + 1
    return out

def find_refs(target_va):
    """adrp+add pairs resolving to target_va (page match)"""
    text = None
    for s in m.segments:
        if (s.get("vmaddr") or 0) >= 0x100000000 and s.get("filesize"):
            text = s
            break
    t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
    blob = data[t_fo:t_fo + t_sz]
    page = target_va & ~0xFFF
    regs = {}
    refs = []
    for ins in md.disasm(blob, t_va):
        if ins.mnemonic == "adrp":
            try:
                regs[ins.op_str.split(",")[0].strip()] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                pass
        elif ins.mnemonic == "add":
            p = [x.strip() for x in ins.op_str.split(",")]
            if len(p) >= 3 and p[1] in regs and p[2].startswith("#"):
                try:
                    v = regs[p[1]] + int(p[2][1:], 16)
                except Exception:
                    continue
                if v == target_va:
                    refs.append(ins.address)
    return refs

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

# ---------- (1) HandleActivationInfoRequest route ----------
print("## (1) HandleActivationInfoRequest")
strs = find_string(b"HandleActivationInfoRequest")
print(f"  string VAs: {[hex(v) for v in strs]}")
for sv in strs:
    refs = find_refs(sv)
    print(f"  refs to {sv:#x}: {[hex(r) for r in refs]}")
    for r in refs:
        # dump context around ref
        window(max(0x100000000, r - 0x40), r + 0x60, f"context of ref {r:#x}")

# ---------- (2) gap ----------
window(0x1002FD240, 0x1002FD348, "(2) gap before third call 0x1002fd304")

# ---------- (3) verify-fail block ----------
window(0x100324C48, 0x100324D00, "(3) verify-fail error block")

# ---------- (4) attempt-2 region x26 tracking ----------
window(0x1002F0044, 0x1002F00E4, "(4) load_and_validate attempt-2 -> line 0x159 error")

# ---------- (5) Failed to activate device ----------
print("\n## (5) 'Failed to activate device.'")
strs5 = find_string(b"Failed to activate device.")
print(f"  string VAs: {[hex(v) for v in strs5]}")
for sv in strs5:
    refs = find_refs(sv)
    print(f"  refs to {sv:#x}: {[hex(r) for r in refs]}")
    for r in refs[:6]:
        window(max(0x100000000, r - 0x30), r + 0x40, f"context of ref {r:#x}")
