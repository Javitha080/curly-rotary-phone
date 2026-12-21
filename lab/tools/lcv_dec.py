"""lockcrypto_verify decode (0x1002e8e7c) + sig-error-string xref.

A: function extent + every named call + digest/trust constants
B: context before 0x100324940 — which cert feeds SecCertificateCopyKey
C: all `add xN, xM, #0xfae` in __text with the base reg's adrp page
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

def window(start, end, title, named_only=False):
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
        elif ins.mnemonic == "add" and len(p_) >= 3 and p_[1] in regs and ins.op_str.split(", ")[2].startswith("#"):
            b_ = regs.get(p_[1])
            if isinstance(b_, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p_[0]] = v_
                    if 0x1003D1000 <= v_ < 0x1003D2000:
                        nm = resolve_slot(v_)
                        if nm:
                            ann = f"  ; slot '{nm}'"
                    else:
                        s = read_cstr(v_, 90)
                        if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; str {s!r}"
                except Exception:
                    regs[p_[0]] = None
            else:
                regs[p_[0]] = None
        elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            nm = stub(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        if named_only and not ann and ins.mnemonic != "bl":
            continue
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

# ---- A: lockcrypto_verify extent ----
VS = 0x1002e8e7c
# extent: back to previous pacibsp, fwd to first retab
o0 = m.vm_to_off(VS)
fs = None
for back in range(0, 0x2000, 4):
    w = struct.unpack_from("<I", data, o0 - back)[0]
    # pacibsp = 0xd503237f
    if w == 0xD503237F:
        fs = VS - back
        break
fe = None
for fwd in range(0, 0x4000, 4):
    w = struct.unpack_from("<I", data, o0 + fwd)[0]
    if w == 0xD65F03C0:  # ret
        fe = VS + fwd
        break
    if w == 0xD65F03C5:  # retab
        fe = VS + fwd
        break
print(f"lockcrypto_verify extent: {fs and hex(fs)}..{fe and hex(fe)}")
if fs and fe and fe > fs:
    window(fs, fe + 4, "A lockcrypto_verify named calls", named_only=True)

# ---- B: cert feed context ----
window(0x1003248b0, 0x100324948, "B which cert -> SecCertificateCopyKey")

# ---- C: +0xfae xref ----
print("\n=== C adds #0xfae with adrp page 0x1003bc000 ===")
text = [s for s in m.sections if s["name"] == "__text"][0]
o = m.vm_to_off(text["addr"])
insns = list(md.disasm(data[o:o + text["size"]], text["addr"]))
regs = {}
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
                if v_ == 0x1003bcfae:
                    print(f"  HIT {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}")
                    for k in range(max(0, idx - 8), min(len(insns), idx + 8)):
                        mark = "  <<<" if k == idx else ""
                        print(f"      {insns[k].address:#x}  {insns[k].mnemonic}\t{insns[k].op_str}{mark}")
                    print("      ---")
            except Exception:
                regs[p_[0]] = None
        else:
            regs[p_[0]] = None
    elif ins.mnemonic in ("mov", "movz", "ldr", "ldur") and p_:
        regs[p_[0]] = None
