"""gate11 — who feeds x24 (the signature-verify cert) into 0x100324948?

Q1 branches (b / b.cond / cbz / tbz / cbnz ...) whose target == 0x100324948
     within _verify_activation_record_certificates' range.
Q2 slot 'AccountTokenCertificate' VA + every adrp/add referencing it.
Q3 dump the discovered pred-block(s).
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

TARGET = 0x100324948
LO, HI = 0x100323000, 0x100326000   # function neighborhood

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

# --- Q1: branches to TARGET ---
print(f"## Q1 branches targeting {TARGET:#x}")
o_lo = m.vm_to_off(LO)
hits = []
for ins in md.disasm(data[o_lo:o_lo + (HI - LO)], LO):
    tgt = None
    if ins.mnemonic in ("b", "bl") and ins.op_str.startswith("#"):
        tgt = int(ins.op_str.lstrip("#"), 16)
    elif ins.mnemonic.startswith("b.") and ins.op_str.startswith("#"):
        tgt = int(ins.op_str.lstrip("#"), 16)
    elif ins.mnemonic in ("cbz", "cbnz", "tbz", "tbnz"):
        parts = ins.op_str.split(", ")
        if parts[-1].startswith("#"):
            tgt = int(parts[-1].lstrip("#"), 16)
    if tgt == TARGET:
        hits.append(ins)
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}")
if not hits:
    print("  NONE — target reached by fall-through or farther branch")

# --- Q2: AccountTokenCertificate slot refs ---
print("\n## Q2 slot 'AccountTokenCertificate' references")
needle = b"AccountTokenCertificate"
i = data.find(needle)
str_va = None
while i != -1:
    va = off_to_vm(i)
    print(f"  string at off={i:#x} va={va}")
    if va and str_va is None:
        str_va = va
    i = data.find(needle, i + 1)

# find pointer to that string (CFString-ish) -> slot candidate chain
slot_vas = []
if str_va:
    pk = struct.pack("<Q", str_va)
    j = data.find(pk)
    while j != -1:
        pv = off_to_vm(j)
        print(f"  ptr-to-string at off={j:#x} va={pv}")
        # a slot is a pointer cell whose deref chain hits this string; also
        # check: does any qword elsewhere hold pv (the slot cell)?
        pk2 = struct.pack("<Q", pv)
        k = data.find(pk2)
        while k != -1:
            kv = off_to_vm(k)
            if kv and 0x1003D1000 <= kv < 0x1003D4000:
                nm = resolve_slot(kv)
                print(f"    slot cell va={kv:#x} resolved={nm!r}")
                slot_vas.append(kv)
            k = data.find(pk2, k + 1)
        j = data.find(pk, j + 1)

# adrp/add refs to slot_vas in neighborhood
for sv in set(slot_vas):
    print(f"\n  refs to slot {sv:#x}:")
    page = sv & ~0xFFF
    imm12 = sv & 0xFFF
    for ins in md.disasm(data[o_lo:o_lo + (HI - LO)], LO):
        if ins.mnemonic == "adrp":
            try:
                ppage = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                continue
            if ppage == page:
                rd = ins.op_str.split(",")[0]
                # look ahead for add rd, rd, #imm12
                try:
                    off2 = m.vm_to_off(ins.address) + 4
                    for k in range(4):
                        ins2 = next(md.disasm(data[off2 + k * 4: off2 + k * 4 + 4], ins.address + 4 + k * 4), None)
                        if ins2 is None:
                            break
                        if ins2.mnemonic == "add" and ins2.op_str.startswith(f"{rd}, {rd}, #"):
                            imm = int(ins2.op_str.split("#")[1], 16)
                            if imm == imm12:
                                print(f"    {ins.address:#x} adrp / {ins2.address:#x} add -> {sv:#x}")
                                break
                        if ins2.mnemonic not in ("add",):
                            break
                except Exception:
                    pass

# --- Q3: dump pred-block candidates: scan backwards from TARGET for a label entry ---
# simplest: dump 0x100324380-0x1003245c0 (mainline before W4b)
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

window(0x100323F80, 0x1003240A4, "read#1 slot (w19) + function entry")
