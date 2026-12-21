"""raise_sites.py — exact raise sites + lockcrypto_verify call decode.

1. ALL occurrences of the 3 needles (per-TU duplicate strings).
2. __text adrp scan: track regs, resolve add within 8 insns, match exact VA.
3. Disasm the error-5 site 0x100324960..0x100324a80 (slot 0xa70 name,
   lockcrypto_verify args) with annotations.
4. Dump cstring 0x1003bd000..0x1003bd2c0 (neighbors of Invalid Randomness).
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def off_to_vm(o):
    for s in m.segments:
        if s["fileoff"] <= o < s["fileoff"] + s["filesize"]:
            return s["vmaddr"] + (o - s["fileoff"])
    return None

def qword(va):
    try:
        return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception:
        return 0

def dec(v):
    if (v >> 62) & 1:
        return None
    return (v & 0xFFFFFFFF) | 0x100000000

def read_cstr(va, limit=160):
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

NEEDLES = [b"Invalid Randomness (actual", b"Invalid activation nonce",
           b"Failed to verify account token signature"]

# 1. all occurrences
targets = set()
print("=== all occurrences ===")
for nd in NEEDLES:
    off = 0
    while True:
        i = data.find(nd, off)
        if i < 0:
            break
        va = off_to_vm(i)
        if va:
            targets.add(va)
            print(f"  {nd[:32]!r} -> {va:#x}")
        off = i + 1

# 2. adrp scan with 8-insn add lookahead
text = [s for s in m.sections if s["name"] == "__text"][0]
o = m.vm_to_off(text["addr"])
insns = list(md.disasm(data[o:o + text["size"]], text["addr"]))
pages = {t & ~0xFFF for t in targets}
regs = {}
print("\n=== raise-site refs ===")
for idx, ins in enumerate(insns):
    p_ = [x.strip() for x in ins.op_str.split(",")]
    if ins.mnemonic == "adrp":
        try:
            regs[p_[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
        except Exception:
            regs[p_[0]] = None
        if regs[p_[0]] in pages:
            base = regs[p_[0]]
            for k in range(idx + 1, min(idx + 9, len(insns))):
                n2 = insns[k]
                q_ = [x.strip() for x in n2.op_str.split(",")]
                if n2.mnemonic == "add" and len(q_) >= 3 and q_[1] == p_[0] and n2.op_str.split(", ")[2].startswith("#"):
                    try:
                        imm_s = n2.op_str.split(", ")[2][1:]
                        v_ = base + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    except Exception:
                        continue
                    if v_ in targets:
                        print(f"  {ins.address:#x} adrp {p_[0]} -> {n2.address:#x} add -> {v_:#x}  {read_cstr(v_, 70)!r}")
                        for k2 in range(max(0, idx - 6), min(len(insns), k + 6)):
                            mark = "  <<<" if k2 in (idx, k) else ""
                            print(f"      {insns[k2].address:#x}  {insns[k2].mnemonic}\t{insns[k2].op_str}{mark}")
                        print("      ---")
                    break
    elif ins.mnemonic == "add" and len(p_) >= 3 and p_[1] in regs:
        b_ = regs.get(p_[1])
        if isinstance(b_, int) and ins.op_str.split(", ")[2].startswith("#"):
            try:
                imm_s = ins.op_str.split(", ")[2][1:]
                v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                regs[p_[0]] = v_
            except Exception:
                regs[p_[0]] = None
        else:
            regs[p_[0]] = None
    elif ins.mnemonic in ("mov", "movz", "ldr", "ldur"):
        if p_:
            regs[p_[0]] = None

# 3. lockcrypto_verify call site
def window(start, end, title):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    o_ = m.vm_to_off(start)
    regs2 = {}
    for ins in md.disasm(data[o_:o_ + (end - start)], start):
        p_ = [x.strip() for x in ins.op_str.split(",")]
        ann = ""
        if ins.mnemonic == "adrp":
            try:
                regs2[p_[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs2[p_[0]] = None
        elif ins.mnemonic == "add" and len(p_) >= 3 and p_[1] in regs2 and ins.op_str.split(", ")[2].startswith("#"):
            b_ = regs2.get(p_[1])
            if isinstance(b_, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs2[p_[0]] = v_
                    if 0x1003D1000 <= v_ < 0x1003D2000:
                        nm = resolve_slot(v_)
                        if nm:
                            ann = f"  ; slot '{nm}'"
                    else:
                        s = read_cstr(v_, 90)
                        if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; str {s!r}"
                except Exception:
                    regs2[p_[0]] = None
            else:
                regs2[p_[0]] = None
        elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            nm = stub(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

window(0x100324940, 0x100324a80, "error-5 / lockcrypto_verify site")

# 4. cstring neighbors
print("\n=== cstring 0x1003bd000..0x1003bd2c0 ===")
off = m.vm_to_off(0x1003bd000)
chunk = data[off:off + 0x2c0]
pos = 0
while pos < len(chunk):
    z = chunk.find(b"\x00", pos)
    if z < 0:
        break
    s = chunk[pos:z]
    if s:
        try:
            print(f"  {0x1003bd000 + pos:#x}  {s.decode('utf-8', 'replace')!r}")
        except Exception:
            pass
    pos = z + 1
