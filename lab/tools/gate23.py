"""gate23 — THE decisive attribution:
   (1) handle_recert option injections: 0x1002fd100-0x1002fd240 (what reaches
       _verify_activation_record@0x1002fd238) and the enclosing function name
   (2) copyRootCertificate(0x10031125c): how it selects cert id 0xa/0xc/0xd/0xe
       -> extract embedded root certs, compute RSA modulus bits for each,
       compare against mad -50 modulus C9C90E49...
   (3) enclosing fn of 0x1002fd238 caller + its make_error funcname strings
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone
from cryptography import x509

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

MAD_MOD = bytes.fromhex("C9C90E494A3458FEC900F4D65DE57211F789EC9526D5C5732F8854451FCAAFD3D1F31D60A6D2DAC5655C9E2FBD0FA7879A7F45C6699015745B2100ACE7FAA3E0F84564B0B773BEF0BE2FFC38BD84C1220EABD30D1E99B43F48E1FF47BC0312594BDF203DFCFA605E7C1F5FD58B9C9894CEF3B063DD5DA5224289006D37325D95")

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
                    else:
                        s = read_cstr(v, 80)
                        if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; str {s!r}"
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

# ---------- (1) handle_recert injections ----------
window(0x1002FD100, 0x1002FD240, "(1) handle_recert option injections before call 0x1002fd238")

# find enclosing function of 0x1002fd238: scan backwards for typical prologue
print("\n## (1b) enclosing function scan (back from 0x1002fd238)")
o = m.vm_to_off(0x1002FC800)
insns = list(md.disasm(data[o:o + (0x1002FD240 - 0x1002FC800)], 0x1002FC800))
fn_start = None
for i, ins in enumerate(insns):
    if ins.mnemonic == "stp" and "x29, x30" in ins.op_str and "[sp" in ins.op_str:
        fn_start = ins.address
    if ins.address == 0x1002FD238:
        break
print(f"  last prologue before call: {fn_start:#x}" if fn_start else "  none found")

# funcname strings for make_error sites in this region
for i, ins in enumerate(insns):
    if ins.mnemonic == "bl" and "#0x100321bf8" in ins.op_str:
        funcname, line = "?", "?"
        for j in range(max(0, i - 10), i):
            a = insns[j]
            if a.mnemonic == "adrp" and a.op_str.startswith("x0, "):
                base = int(a.op_str.split(", ")[1].lstrip("#"), 16)
                for k in range(j + 1, i):
                    b2 = insns[k]
                    if b2.mnemonic == "add" and b2.op_str.startswith("x0, x0, #"):
                        imm = b2.op_str.split("#")[1]
                        v = base + (int(imm, 16) if imm.startswith("0x") else int(imm))
                        s = read_cstr(v, 60)
                        if s:
                            funcname = s
            if a.mnemonic == "mov" and a.op_str.startswith("w1, #"):
                line = a.op_str.split("#")[1]
        print(f"  make_error @{ins.address:#x} funcname={funcname!r} line={line}")

# ---------- (2) copyRootCertificate ----------
window(0x10031125C, 0x100311400, "(2) copyRootCertificate")

# ---------- (2b) extract PEM certs from binary and size them ----------
print("\n## (2b) embedded PEM certificates + modulus bits")
import re
from cryptography.hazmat.primitives.serialization import load_pem_public_key
found = []
for mm in re.finditer(rb"-----BEGIN CERTIFICATE-----", data):
    start = mm.start()
    end = data.find(b"-----END CERTIFICATE-----", start)
    if end < 0 or end - start > 20000:
        continue
    end += len(b"-----END CERTIFICATE-----")
    pem = data[start:end]
    # vm addr
    va = None
    for s in m.segments:
        if s.get("filesize") and s["fileoff"] <= start < s["fileoff"] + s["filesize"]:
            va = s["vmaddr"] + (start - s["fileoff"])
            break
    try:
        cert = x509.load_pem_x509_certificate(pem)
        pub = cert.public_key()
        from cryptography.hazmat.primitives.asymmetric import rsa as _rsa
        if isinstance(pub, _rsa.RSAPublicKey):
            bits = pub.key_size
            mod = pub.public_numbers().n.to_bytes(bits // 8, "big")
            match = "  <<< MATCHES mad -50 modulus" if mod == MAD_MOD else ""
            print(f"  va={va and hex(va)} bits={bits} subject={cert.subject.rfc4514_string()[:70]}{match}")
            found.append((va, bits, cert))
        else:
            print(f"  va={va and hex(va)} NON-RSA subject={cert.subject.rfc4514_string()[:70]}")
    except Exception as e:
        print(f"  va={va and hex(va)} parse-fail {type(e).__name__}: {e}")

# also search raw DER certs (no PEM)
print("\n## (2c) raw DER cert search (SEQUENCE + 30 82)")
# too fuzzy — instead search modulus bytes of candidate: skip unless PEM found none

# ---------- (3) callers of enclosing region: who calls 0x1002fd238's function ----------
print("\n## (3) BL callers of fn near 0x1002fd238 (assume start=fn_start above)")
if fn_start:
    text = None
    for s in m.segments:
        if (s.get("vmaddr") or 0) >= 0x100000000 and s.get("filesize"):
            text = s
            break
    t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
    blob = data[t_fo:t_fo + t_sz]
    for off in range(0, len(blob) - 4, 4):
        w = struct.unpack_from("<I", blob, off)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm26 = w & 0x3FFFFFF
            if imm26 & (1 << 25):
                imm26 -= (1 << 26)
            tgt = t_va + off + (imm26 << 2)
            if tgt == fn_start:
                print(f"  {fn_start:#x} <- caller {t_va + off:#x}")
