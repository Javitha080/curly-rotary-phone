"""Where is 'Invalid Randomness (actual, expected)' raised, and does
SkipActivationRandomnessCheck gate it?  (mobileactivationd 24B156)

1. find string VAs for:
     'Invalid Randomness' / 'Invalid activation nonce'
2. adrp+add xref scan over __TEXT for references
3. disasm +-0x60 around each hit, annotate slots/calls
4. inside the enclosing function, list reads of the option slot(s):
     SkipActivationRandomnessCheck (options offset seen in verify body)
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def qword(va):
    try:
        return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception:
        return 0

def dec(v):
    if (v >> 62) & 1:
        return None
    return (v & 0xFFFFFFFF) | TEXT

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

# ---- 1. strings ----
needles = [b"Invalid Randomness", b"Invalid activation nonce", b"Invalid Randomness (actual"]
str_vas = {}
for nd in needles:
    off = 0
    while True:
        i = data.find(nd, off)
        if i < 0:
            break
        # map file offset -> vm
        for va in range(TEXT, TEXT + 0x10000000, 0x1000):
            pass
        off = i + 1
        str_vas.setdefault(nd.decode(), []).append(i)

# build offset->vm from segments once
def off_to_vm(o):
    for s in m.segments:
        if s["fileoff"] <= o < s["fileoff"] + s["filesize"]:
            return s["vmaddr"] + (o - s["fileoff"])
    return None

print("=== string VAs ===")
target_offs = []
for nd in needles:
    off = 0
    while True:
        i = data.find(nd, off)
        if i < 0:
            break
        va = off_to_vm(i)
        print(f"  {nd.decode()!r} file@{i:#x} vm={va and hex(va)}  text={read_cstr(va or 0, 120)!r}")
        if va and nd == b"Invalid Randomness":
            target_offs.append(va)
        off = i + 1

# ---- 2. adrp+add xrefs (only within __text/__stubs sections) ----
secs = [s for s in m.sections if s["name"] in ("__text", "__stubs")]
print("\n=== sections ===")
for s in secs:
    print(f"  {s['seg']}.{s['name']:12} {s['addr']:#x} +{s['size']:#x}")

text_ranges = [(s["addr"], s["addr"] + s["size"]) for s in secs]
print("\n=== adrp+add refs to target string(s) ===")
regs = {}
hits = []
for a0, a1 in text_ranges:
    o = m.vm_to_off(a0)
    insns = list(md.disasm(data[o:o + (a1 - a0)], a0))
    for idx, ins in enumerate(insns):
        p_ = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp":
            try:
                regs[p_[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs[p_[0]] = None
        elif ins.mnemonic == "add" and len(p_) >= 3 and p_[1] in regs and ins.op_str.split(", ")[2].startswith("#"):
            b_ = regs.get(p_[1])
            if isinstance(b_, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p_[0]] = v_
                    if v_ in target_offs:
                        hits.append((insns, idx, v_))
                except Exception:
                    regs[p_[0]] = None
            else:
                regs[p_[0]] = None

# ---- 3. context around hits ----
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
        elif ins.mnemonic == "add" and len(p_) >= 3 and p_[0] == p_[1] and ins.op_str.split(", ")[2].startswith("#"):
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

for insns, idx, v in hits:
    print(f"  hit {insns[idx].address:#x} -> {v:#x}")

# ---- 3. context around hits ----
def window(insns, idx, v):
    addr = insns[idx].address
    start = max(addr - 0x40, insns[0].address)
    end = addr + 0xA0
    print(f"\n=== ctx for {v:#x} @ {addr:#x} ===")
    o_ = m.vm_to_off(start)
    regs2 = {}
    shown = 0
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
        if start <= ins.address <= end:
            print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")
            shown += 1
        if ins.address > end:
            break

for insns, idx, v in hits:
    window(insns, idx, v)

# ---- 4. function extent + option-slot reads around hit ----
for insns, idx, v in hits:
    addr = insns[idx].address
    fs = None
    for j in range(idx, max(0, idx - 4000), -1):
        if insns[j].mnemonic == "pacibsp":
            fs = insns[j].address
            break
    if fs is None:
        continue
    fe = None
    for j in range(idx, min(len(insns), idx + 8000)):
        if insns[j].mnemonic == "retab":
            fe = insns[j].address
            break
    print(f"\n=== enclosing func {fs:#x}..{fe and hex(fe)} (string {v:#x} in it) ===")
    if fe is None:
        continue
    o_ = m.vm_to_off(fs)
    regs3 = {}
    slots = []
    for ins in md.disasm(data[o_:o_ + (fe - fs + 4)], fs):
        p_ = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp":
            try:
                regs3[p_[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs3[p_[0]] = None
        elif ins.mnemonic == "add" and len(p_) >= 3 and p_[1] in regs3 and ins.op_str.split(", ")[2].startswith("#"):
            b_ = regs3.get(p_[1])
            v_ = None
            if isinstance(b_, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                except Exception:
                    v_ = None
            regs3[p_[0]] = v_
            if v_ and 0x1003D1000 <= v_ < 0x1003D2000:
                nm = resolve_slot(v_)
                if nm:
                    slots.append((ins.address, v_, nm))
    print("  slot reads in func:")
    for a, vv, nm in slots:
        print(f"    {a:#x}  {vv:#x}  '{nm}'")
