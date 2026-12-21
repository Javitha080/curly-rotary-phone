"""Gate decode round 2.

1. window 0x1002fd0e4..0x1002fd168  -> what dict is x27 (UseFactoryCertificates source)
2. window 0x1003246e8..0x100324980  -> SkipUCRTValidation=1 path: skip lockcrypto_verify?
3. verify_ucrt 0x1002da638          -> return-1 vs return-2 condition
4. slot scan: EnforceValidActivationRecord / EnforceValidActivationRecordOverride /
   IgnoreNetworkCertificateErrors -> raw adrp/add xref scan
5. enclosing fn of SkipCertificateValidation reader 2 @0x100305674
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

def read_cstr(va, limit=110):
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

def enclosing_fn(va):
    o = m.vm_to_off(va)
    for back in range(0, 0x9000, 4):
        w = struct.unpack_from("<I", data, o - back)[0]
        if w in (0xD503245F, 0xD503241F):
            return va - back
    return None

def window(start, end, title, skip_retain=True):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    fn = enclosing_fn(start)
    print(f"  enclosing fn ~{fn and hex(fn)}")
    o_ = m.vm_to_off(start)
    regs = {}
    for ins in md.disasm(data[o_:o_ + (end - start)], start):
        p_ = [x.strip() for x in ins.op_str.split(",")]
        ann = ""
        if ins.mnemonic == "adrp":
            try:
                regs[p_[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs[p_[0]] = None
        elif ins.mnemonic == "add" and len(p_) >= 3 and p_[0] == p_[1] and ins.op_str.split(", ")[2].startswith("#"):
            b_ = regs.get(p_[1])
            if isinstance(b_, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p_[0]] = v_
                    if 0x1003D1000 <= v_ < 0x1003D3000:
                        nm = resolve_slot(v_)
                        if nm:
                            ann = f"  ; slot '{nm}'"
                    else:
                        s = read_cstr(v_, 80)
                        if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; str {s!r}"
                except Exception:
                    regs[p_[0]] = None
            else:
                regs[p_[0]] = None
        elif ins.mnemonic in ("ldr", "ldur") and "[" in ins.op_str:
            try:
                rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
                inner = rest[1:-1] if rest.startswith("[") else ""
                if ", #" in inner:
                    b, is_ = inner.split(", #")
                    immv = int(is_, 16) if is_.startswith("0x") else int(is_)
                else:
                    b, immv = inner.strip().rstrip("]"), 0
                bv = regs.get(b.strip())
                if isinstance(bv, int):
                    tgt = bv + immv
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
                if skip_retain and nm.startswith(("_objc_retain", "_objc_release", "_objc_autorelease")):
                    continue
                ann = f"  ; {nm}"
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

# 1: x27 origin / UseFactoryCertificates dict
window(0x1002fd0e4, 0x1002fd168, "x27 dict origin before UseFactoryCertificates read")

# 2: SkipUCRTValidation=1 path
window(0x1003246e8, 0x100324980, "SkipUCRT path from 0x1003246f8")

# 3: verify_ucrt return conditions
START = 0x1002da638
o0 = m.vm_to_off(START)
end = START + 0x4000
for off in range(4, 0x4000, 4):
    w = struct.unpack_from("<I", data, o0 + off)[0]
    if w in (0xD503245F, 0xD503241F):
        end = START + off
        break
print(f"\n=== verify_ucrt {START:#x}..{end:#x} (size {end-START:#x}) : returns + calls + slots ===")
o = m.vm_to_off(START)
regs = {}
for ins in md.disasm(data[o:o + (end - START)], START):
    p_ = [x.strip() for x in ins.op_str.split(",")]
    ann = ""
    report = False
    if ins.mnemonic == "adrp":
        try:
            regs[p_[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
        except Exception:
            regs[p_[0]] = None
    elif ins.mnemonic == "add" and len(p_) >= 3 and p_[0] == p_[1] and ins.op_str.split(", ")[2].startswith("#"):
        b_ = regs.get(p_[1])
        if isinstance(b_, int):
            try:
                imm_s = ins.op_str.split(", ")[2][1:]
                v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                regs[p_[0]] = v_
                if 0x1003D1000 <= v_ < 0x1003D3000:
                    nm = resolve_slot(v_)
                    if nm:
                        ann = f"  ; slot '{nm}'"
                        report = True
            except Exception:
                regs[p_[0]] = None
        else:
            regs[p_[0]] = None
    if ins.mnemonic == "bl" and ins.op_str.startswith("#"):
        nm = stub(int(ins.op_str.lstrip("#"), 16))
        if nm and not nm.startswith(("_objc_retain", "_objc_release", "_objc_autorelease", "_objc_msgSend$isEqual")):
            ann = f"  ; {nm}"
            report = True
    if ins.mnemonic in ("mov", "movz", "movk") and p_ and p_[0] in ("w0", "x0") and len(p_) >= 2 and p_[1].startswith("#"):
        report = True
    if ins.mnemonic in ("cset", "csel") and p_ and p_[0] in ("w0", "x0"):
        report = True
    if ins.mnemonic in ("ret", "retab"):
        report = True
    if ins.mnemonic in ("cmp", "tbz", "tbnz") and p_ and p_[0] in ("w0", "x0", "w25", "x25", "w19", "x19"):
        report = True
    if report:
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

# 4: slot scan + raw xrefs
print("\n=== option slot scan ===")
WANTED = {"EnforceValidActivationRecord", "EnforceValidActivationRecordOverride",
          "IgnoreNetworkCertificateErrors", "SkipUCRTValidation", "UseQACertificates"}
slots = {}
for va in range(0x1003d1000, 0x1003d3000, 8):
    s = resolve_slot(va)
    if s in WANTED:
        slots[s] = va
        print(f"  {s} @ {va:#x}")

text_file = m.vm_to_off(0x100000000)
chunk = data[text_file:text_file + 0x400000]
adrps = []
for i in range(0, len(chunk) - 4, 4):
    w = struct.unpack_from("<I", chunk, i)[0]
    if (w & 0x9F000000) == 0x90000000:
        rd = w & 0x1F
        immhi = (w >> 5) & 0x7FFFF
        immlo = (w >> 29) & 0x3
        imm = (immhi << 2) | immlo
        if imm & 0x100000:
            imm -= 0x200000
        pc = 0x100000000 + i
        page = (pc & ~0xFFF) + (imm << 12)
        adrps.append((i, rd, page))

def is_add_imm(w, rn, rd):
    if (w & 0xFFC00000) != 0x91000000:
        return None
    if (w & 0x1F) != rd:
        return None
    if ((w >> 5) & 0x1F) != rn:
        return None
    return (w >> 10) & 0xFFF

for name, tva in slots.items():
    page = tva & ~0xFFF
    off12 = tva & 0xFFF
    hits = []
    for off, rd, pg in adrps:
        if pg != page:
            continue
        for j in range(1, 7):
            o2 = off + j * 4
            if o2 + 4 > len(chunk):
                break
            w = struct.unpack_from("<I", chunk, o2)[0]
            a = is_add_imm(w, rd, rd)
            if a == off12:
                hits.append(0x100000000 + o2)
                break
            if (w & 0xFFC00000) == 0xF9400000 and ((w >> 5) & 0x1F) == rd:
                imm = ((w >> 10) & 0xFFF) * 8
                if imm == off12:
                    hits.append(0x100000000 + o2)
                    break
    print(f"\n  {name} ({tva:#x}): {len(hits)} refs")
    for pc in hits:
        fn = enclosing_fn(pc)
        print(f"    {pc:#x}  (fn ~{fn and hex(fn)})")

# 5: enclosing fn of reader2
print(f"\nreader2 0x100305674 enclosing fn = {enclosing_fn(0x100305674) and hex(enclosing_fn(0x100305674))}")
