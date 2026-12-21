"""Gate decode round 3 — crux points.

1. handle_activate entry 0x1002fce30..0x1002fce90 : arg regs -> x27/x19/x24/x22
2. merged-dict construction 0x1002fceb0..0x1002fceec
3. EnforceValidActivationRecord readers 0x1002f1e80..0x1002f1f40, 0x1002f2020..0x1002f20a0
4. 0x1002fe1f8 context (ark_set key load or option read?)
5. verify_ucrt epilogue 0x1002daf00..0x1002daf90 : return value source
6. SecCertificateCopyKey path 0x100324900..0x100324a48 : x24 origin + lockcrypto_verify args
7. branch-source scan inside verify_activation_record_certificates (0x100324014..0x100324f00)
   targeting {0x1003246e8, 0x1003246f4, 0x1003246f8, 0x100324948, 0x100324974, 0x10032497c}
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

def window(start, end, title, skip_retain=True):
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
                if skip_retain and nm.startswith(("_objc_retain", "_objc_release", "_objc_autorelease")):
                    continue
                ann = f"  ; {nm}"
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

window(0x1002fce30, 0x1002fce90, "handle_activate entry (arg regs)")
window(0x1002fceb0, 0x1002fcef4, "merged dict construction")
window(0x1002f1e80, 0x1002f1f40, "EnforceValidActivationRecord ref 1")
window(0x1002f2020, 0x1002f20a0, "EnforceValidActivationRecord ref 2")
window(0x1002fe1d0, 0x1002fe240, "ref 3 @0x1002fe1f8 (handle_activate)")
window(0x1002daf00, 0x1002daf90, "verify_ucrt epilogue (return source)")
window(0x100324900, 0x100324a48, "SecCertificateCopyKey + lockcrypto_verify args")

# 7: branch sources
print("\n=== branch sources inside verify_activation_record_certificates ===")
TARGETS = {0x1003246E8, 0x1003246F4, 0x1003246F8, 0x100324948, 0x100324974, 0x10032497C}
start, end = 0x100324014, 0x100324f00
o = m.vm_to_off(start)
for ins in md.disasm(data[o:o + (end - start)], start):
    if ins.mnemonic.startswith("b") and ins.op_str.startswith("#"):
        try:
            t = int(ins.op_str.lstrip("#"), 16)
        except Exception:
            continue
        if t in TARGETS:
            print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}   <- reaches {t:#x}")
    if ins.mnemonic in ("cbz", "cbnz", "tbz", "tbnz"):
        try:
            t = int(ins.op_str.rsplit(", ", 1)[1].lstrip("#"), 16)
        except Exception:
            continue
        if t in TARGETS:
            print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}   <- reaches {t:#x}")

# also: who sets x24 before 0x100324948? print mov/ldr to x24 in 0x100324760..0x100324950
print("\n=== x24 writes 0x100324700..0x100324950 ===")
o = m.vm_to_off(0x100324700)
for ins in md.disasm(data[o:o + (0x100324950 - 0x100324700)], 0x100324700):
    p_ = [x.strip() for x in ins.op_str.split(",")]
    if p_ and p_[0] == "x24" and ins.mnemonic in ("mov", "ldr", "ldur", "movz", "add", "adrp"):
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}")
