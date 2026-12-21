"""gate28 — find handle_activate callers + decode arg2 (options) construction
   (1) all BL sites targeting 0x1002fce48 (handle_activate entry) — dump +-0x80
       around each to see what x2 (arg2 options) is
   (2) init_lockdown_server_block_invoke region: how HandleActivationInfoRequest
       routes (string cfstring 0x1003f4088 via fixups pointer / or strcmp table)
   (3) also find refs to cfstring 0x1003f4088 using ldr-from-ptr pattern:
       adrp to a __DATA slot holding the cfstring ptr, then ldr -> compare
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone
import fixups

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True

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
                    elif 0x1003E0000 <= v < 0x100400000:
                        s2 = fixups.cfstring_at(v)
                        if s2:
                            ann = f"  ; cfstr {s2!r}"
                        else:
                            s2 = read_cstr(v, 60)
                            if s2 and all(32 <= ord(c) < 127 for c in s2):
                                ann = f"  ; str {s2!r}"
                    else:
                        s2 = read_cstr(v, 80)
                        if s2 and len(s2) > 3 and all(32 <= ord(c) < 127 for c in s2):
                            ann = f"  ; str {s2!r}"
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
                    elif 0x1003E0000 <= tgt < 0x100400000:
                        s2 = fixups.cfstring_at(tgt)
                        if s2:
                            ann = f"  ; cfstr {s2!r}"
                    pv = dec(qword(tgt))
                    if pv:
                        s2 = read_cstr(pv, 80)
                        if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                            ann = f"  ; = {s2!r}"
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

# (1) BLs to handle_activate 0x1002fce48
TARGET = 0x1002FCE48
segs = [s for s in m.segments if (s.get("vmaddr") or 0) >= 0x100000000 and s.get("filesize")]
print("## (1) BL sites to handle_activate 0x1002fce48")
bls = []
for text in segs:
    t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
    for ins in md.disasm(data[t_fo:t_fo + t_sz], t_va):
        if ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            try:
                if int(ins.op_str.lstrip("#"), 16) == TARGET:
                    bls.append(ins.address)
            except Exception:
                pass
print("  ", [hex(b) for b in bls])
for b in bls:
    window(max(0x100000000, b - 0x90), b + 0x20, f"caller context {b:#x}")

# (2) refs to 'HandleActivationInfoRequest' cfstring 0x1003f4088 via ANY
#     adrp/add OR adrp/ldr (ptr table) in code
CF = 0x1003F4088
print("\n## (2) any code refs to cfstring 0x1003f4088 (adrp page hits)")
for text in segs:
    t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
    regs = {}
    for ins in md.disasm(data[t_fo:t_fo + t_sz], t_va):
        if ins.mnemonic == "adrp":
            try:
                regs[ins.op_str.split(",")[0].strip()] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                pass
        elif ins.mnemonic in ("add", "ldr", "ldur"):
            # add imm
            p = [x.strip() for x in ins.op_str.split(",")]
            if ins.mnemonic == "add" and len(p) >= 3 and p[1] in regs and p[2].startswith("#"):
                try:
                    v = regs[p[1]] + int(p[2][1:], 16)
                    if v == CF:
                        print(f"  add-ref {ins.address:#x}")
                except Exception:
                    pass
            # ldr from [reg, #imm] where result is the CF ptr location (adrp page = CF page)
            if ins.mnemonic in ("ldr", "ldur") and "[" in ins.op_str:
                try:
                    rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
                    inner = rest[1:-1] if rest.startswith("[") else ""
                    if ", #" in inner:
                        b2, i2 = inner.split(", #")
                        imm = int(i2, 16) if i2.startswith("0x") else int(i2)
                    else:
                        b2, imm = inner.strip().rstrip("]"), 0
                    bv = regs.get(b2.strip())
                    if isinstance(bv, int) and bv + imm == CF:
                        print(f"  ldr-ref {ins.address:#x} {ins.op_str}")
                except Exception:
                    pass

# (3) where is 'Options' key read in the lockdown dispatcher? find cfstring 'Options'
hits = fixups.find_cfstrings("Options")
print("\n## (3) cfstrings named Options:", [(hex(v), s) for v, s in hits][:10])
