"""1: window 0x1002fd160..0x1002fd240 (verify call A vs B routing condition).
2: find 'SkipCertificateValidation' slot address + all text xrefs (adrp/add pairs).
3: verify_ucrt (0x1002da638) extent + slot refs + return-immediate writes."""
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

def read_cstr(va, limit=120):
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

def window(start, end, title):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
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
                ann = f"  ; {nm}"
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

window(0x1002fd160, 0x1002fd240, "verify call A vs B routing")

# 2: find SkipCertificateValidation slot
print("\n=== SkipCertificateValidation slot scan ===")
target_va = None
for va in range(0x1003d1000, 0x1003d3000, 8):
    s = resolve_slot(va)
    if s == "SkipCertificateValidation":
        target_va = va
        print(f"  slot @ {va:#x}")
        break
if target_va:
    # scan text for adrp/add producing this address
    print("  xrefs (adrp page + add offset matching):")
    page = target_va & ~0xFFF
    off12 = target_va & 0xFFF
    text_o = m.vm_to_off(0x100000000)
    # find __TEXT extent: scan first 0x400000 of file as code
    insns = list(md.disasm(data[text_o:text_o + 0x400000], 0x100000000))
    adrp_regs = {}
    for i, ins in enumerate(insns):
        p_ = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp":
            try:
                adrp_regs[p_[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                pass
        elif ins.mnemonic == "add" and len(p_) >= 3 and p_[0] == p_[1] and ins.op_str.split(", ")[2].startswith("#"):
            b_ = adrp_regs.get(p_[1])
            if isinstance(b_, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    if v_ == target_va:
                        # find enclosing function: walk back for pacibsp
                        fn = None
                        for j in range(i, max(0, i - 3000), -1):
                            if insns[j].mnemonic == "pacibsp":
                                fn = insns[j].address
                                break
                        print(f"    {ins.address:#x}  (fn ~{fn and hex(fn)})")
                except Exception:
                    pass

# 3: verify_ucrt
START = 0x1002da638
o0 = m.vm_to_off(START)
end = START + 0x4000
for off in range(4, 0x4000, 4):
    w = struct.unpack_from("<I", data, o0 + off)[0]
    if w in (0xD503245F, 0xD503241F):
        end = START + off
        break
print(f"\n=== verify_ucrt: {START:#x}..{end:#x} (size {end-START:#x}) ===")
o = m.vm_to_off(START)
insns = list(md.disasm(data[o:o + (end - START)], START))
regs = {}
for i, ins in enumerate(insns):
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
            except Exception:
                regs[p_[0]] = None
        else:
            regs[p_[0]] = None
    report = bool(ann and "slot" in ann)
    if ins.mnemonic == "bl" and ins.op_str.startswith("#"):
        nm = stub(int(ins.op_str.lstrip("#"), 16))
        if nm and not nm.startswith(("_objc_retain", "_objc_release", "_objc_autorelease")):
            ann = f"  ; {nm}"
            report = True
    if ins.mnemonic in ("mov", "movz") and p_ and p_[0] in ("w0", "x0") and len(p_) == 2 and p_[1].startswith("#"):
        report = True
    if ins.mnemonic == "cset" and p_ and p_[0] in ("w0", "x0", "w8", "x8", "w9", "x9"):
        report = True
    if ins.mnemonic in ("ret", "retab"):
        report = True
    if report:
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")
