"""lockcrypto_digest_data (0x1002e8d58) + SecKeyVerifySignature context.
Which digest does lockcrypto_verify use?  Which cert feeds the key?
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
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

# digest helper extent: back to pacibsp, fwd to retaa/ret/retab
def extent(vs, back=0x800, fwd=0x1000):
    o0 = m.vm_to_off(vs)
    fs = None
    for b in range(0, back, 4):
        if struct.unpack_from("<I", data, o0 - b)[0] == 0xD503237F:
            fs = vs - b
            break
    fe = None
    for f in range(0, fwd, 4):
        w = struct.unpack_from("<I", data, o0 + f)[0]
        if w in (0xD65F03C0, 0xD65F03C5, 0xD65F0BFF, 0xD65F0FFF):  # ret/retab/retaa/retab?):
            fe = vs + f
            break
    return fs, fe

fs, fe = extent(0x1002e8d58)
print(f"lockcrypto_digest_data extent: {fs and hex(fs)}..{fe and hex(fe)}")
if fs and fe:
    window(fs, fe + 4, "A lockcrypto_digest_data full")

window(0x1002e8ec0, 0x1002e8f70, "B SecKeyVerifySignature call context")

# which record cert feeds SecCertificateCopyKey @0x100324948 — scan back for its x24
window(0x100324700, 0x100324950, "C cert source before SecCertificateCopyKey (named only shown below)")
