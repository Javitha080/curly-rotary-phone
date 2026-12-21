"""Gate decode round 5.

1. isNSData body 0x10033a1f0..0x10033a240  (object-or-nil vs bool)
2. window 0x1002fd300..0x1002fd3f0 : x24/x22 provenance at verify call B + call C site
3. verify_activation_record body 0x100325068..0x1003255c0 : filtered
   (bl non-retain, slot refs, cmp/tbz/tbnz/cset, mov reg,#imm) -> required record keys
4. handle_activate caller 1 context 0x10032d0a0..0x10032d150
5. handle_activate caller 2 context 0x10032f620..0x10032f6d0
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

def ann_for(ins, regs):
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
        except Exception:
            pass
    elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
        nm = stub(int(ins.op_str.lstrip("#"), 16))
        if nm:
            ann = f"  ; {nm}"
    return ann

def window(start, end, title, filt=None):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    o_ = m.vm_to_off(start)
    regs = {}
    for ins in md.disasm(data[o_:o_ + (end - start)], start):
        ann = ann_for(ins, regs)
        if filt == "verify":
            p_ = [x.strip() for x in ins.op_str.split(",")]
            keep = bool(ann and ("slot" in ann or "str " in ann))
            if ins.mnemonic == "bl" and ann:
                nm = ann.split("; ")[1]
                if nm.startswith(("_objc_retain", "_objc_release", "_objc_autorelease")):
                    keep = False
                else:
                    keep = True
            elif ins.mnemonic in ("cmp", "tbz", "tbnz") and p_ and p_[0] in ("w0", "x0", "w19", "x19", "w20", "w21", "w22", "w23", "w24", "w25", "x25"):
                keep = True
            elif ins.mnemonic == "cset" and p_ and p_[0] in ("w0", "x0", "w19", "w20", "w21", "w22", "w23", "w24", "w25"):
                keep = True
            elif ins.mnemonic in ("mov", "movz") and p_ and len(p_) == 2 and p_[1].startswith("#") and p_[0] in ("w0", "x0", "w19", "w20", "w21", "w22", "w23", "w24", "w25", "w26", "w27"):
                keep = True
            elif ins.mnemonic in ("cbz", "cbnz") and p_ and p_[0] in ("x0", "w0", "x19", "x20", "x21", "x22", "x23", "x24", "x25"):
                keep = True
            elif ins.mnemonic in ("ret", "retab"):
                keep = True
            if not keep:
                continue
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

window(0x10033A1F0, 0x10033A250, "isNSData body")
window(0x1002FD300, 0x1002FD3F0, "x24/x22 provenance before call B")
window(0x100325068, 0x1003255C0, "verify_activation_record body (filtered)", filt="verify")
window(0x10032D0A0, 0x10032D150, "handle_activate caller 1")
window(0x10032F620, 0x10032F6D0, "handle_activate caller 2")
