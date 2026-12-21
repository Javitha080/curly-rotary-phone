"""gate53 — name the 4 stored handshake keys + find SecKey construction/verify sites

Run #4 design inputs:
[1] resolve const qwords -> cfstring names:
      0x1003d1b78 / 0x1003d1b90 / 0x1003d1b98 / 0x1003d1ba0  (the 4 response keys)
      0x1003d1430 (ActivationResponseHeaders) 0x1003d1b58 (ARS) 0x1003d1120 (key-name slot)
[2] build stub map: scan __TEXT for adrp x16 / ldr x16,[x16,#imm] / br x16 -> stub VA -> import name (via got_binds)
[3] callers of SecKey*/ccec*/ccrsa*/cchybridsig* stubs -> annotate windows (key construction + verify)
[4] data refs (adrp+ldr GOT) to kSecAttr* imports -> attribute dicts (key type/size -> alg)
[5] enclosing_fn fixed (paciasp too) -> createTunnel1ActivationInfo head from ref 0x10032ac28
"""
import pathlib, struct, sys
sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M, capstone, fixups

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN)); data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN); md.skipdata = True
L = []

def cstr(va, n=140):
    try:
        o = m.vm_to_off(va); e = data.index(b"\x00", o); return data[o:e][:n].decode("utf-8", "replace")
    except Exception: return ""
def qword(va):
    try: return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception: return 0
def u32(va):
    try: return struct.unpack_from("<I", data, m.vm_to_off(va))[0]
    except Exception: return 0
def dec(v): return None if (v >> 62) & 1 else (v & 0xFFFFFFFF) | 0x100000000
def adrp_page(w, pc):
    if (w & 0x9F000000) != 0x90000000: return None
    rd = w & 0x1F
    immhi = (w >> 5) & 0x7FFFF
    immlo = (w >> 29) & 0x3
    imm = (immhi << 2) | immlo
    if imm & 0x100000: imm -= 0x200000
    return rd, (pc & ~0xFFF) + (imm << 12)

try:
    GB = dict(fixups.got_binds())
except Exception as e:
    GB = {}; L.append(f"[got] err {e}")

def resolve_ptr(va):
    q = qword(va)
    d = dec(q)
    if d:
        try:
            s = fixups.cfstring_at(d)
            if s: return f"cfstr@{hex(d)} {s!r}"
        except Exception: pass
        s = cstr(d, 90)
        if s and all(32 <= ord(c) < 127 for c in s[:40]) and len(s) > 2:
            return f"str@{hex(d)} {s!r}"
        return f"ptr->{hex(d)}"
    return f"raw={hex(q)}"

# ---- [1] name the key consts ------------------------------------------
L.append("[1] key consts:")
for va in (0x1003d1b78, 0x1003d1b90, 0x1003d1b98, 0x1003d1ba0,
           0x1003d1430, 0x1003d1b58, 0x1003d1120, 0x1003d1640, 0x1003d2218, 0x1003d2248):
    L.append(f"  {hex(va)}: {resolve_ptr(va)}")

# ---- [2] stub map -------------------------------------------------------
stubs = {}
va = 0x100000000
while va < 0x100360000 - 12:
    if u32(va) & 0xFF00001F == 0x90000010 and u32(va+4) == 0xF9400210 and u32(va+8) == 0xD61F0200:
        ap = adrp_page(u32(va), va)
        if ap:
            rd, page = ap
            w2 = u32(va + 4)
            slot = page + (((w2 >> 10) & 0xFFF) << 3)
            name = GB.get(slot)
            if name:
                stubs[va] = name
    va += 4
L.append(f"[2] stubs mapped: {len(stubs)}")
interesting = {a: n for a, n in stubs.items()
               if any(k in n for k in ("SecKey", "ccec", "ccrsa", "cchybrid", "SecCertificate", "SecTrust"))}
L.append(f"[2] crypto stubs ({len(interesting)}): " + ", ".join(f"{hex(a)}={n}" for a, n in sorted(interesting.items(), key=lambda t: t[1]))[:1500])

# ---- helpers ------------------------------------------------------------
def dstr_cfs(v):
    try:
        s = fixups.cfstring_at(v)
        if s: return s
    except Exception: pass
    s = cstr(v, 70)
    if s and all(32 <= ord(c) < 127 for c in s[:40]) and len(s) > 2: return s
    return None

def imp_name(t):
    if t in stubs: return stubs[t]
    if t in GB: return GB[t]
    return None

def win(label, a, b):
    L.append(f"\n--- {label} {hex(a)}-{hex(b)}")
    off = m.vm_to_off(a); va = a; regs = {}
    while va < b:
        try:
            ins = next(iter(md.disasm(data[off:off+4], va)), None)
            if not ins: va += 4; off += 4; continue
            s = f"{ins.mnemonic} {ins.op_str}"; ops = [o.strip() for o in ins.op_str.split(",")]
            mn = ins.mnemonic
            if mn in ("adrp", "adr") and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            if mn == "add" and len(ops) > 2 and ops[2].startswith("#0x") and ops[0] in regs:
                v = regs[ops[0]] + int(ops[2][1:], 16); s += f"  ; {hex(v)}"
                t = dstr_cfs(v)
                if t: s += f" '{t}'"
            if mn == "ldr" and "#0x" in ins.op_str and len(ops) > 1:
                try:
                    base = ops[1].split("[")[1].split(",")[0].strip()
                    imm = int(ops[1].split("#")[1].split("]")[0], 16)
                    if base in regs:
                        slot = regs[base] + imm; s += f"  ; [{hex(slot)}]"
                        nm = GB.get(slot)
                        if nm: s += f" import:{nm}"
                        else:
                            d = dec(qword(slot))
                            if d:
                                t = dstr_cfs(d)
                                if t: s += f" -> '{t}'"
                except Exception: pass
            if mn == "ldr" and "#0x" not in ins.op_str and len(ops) > 1 and ops[0] in ("x2", "x1", "x0"):
                # ldr x2, [x8] with x8 known -> resolve key name
                try:
                    base = ops[1].split("[")[1].split("]")[0].strip()
                    if base in regs:
                        slot = regs[base]
                        nm = GB.get(slot)
                        if nm: s += f"  ; [{hex(slot)}] import:{nm}"
                        else:
                            d = dec(qword(slot))
                            if d:
                                t = dstr_cfs(d)
                                if t: s += f"  ; [{hex(slot)}] -> '{t}'"
                except Exception: pass
            if mn.startswith("b") and "#" in ins.op_str and mn != "bl":
                s += f"  -> {ins.op_str.split('#')[-1]}"
            if mn == "bl":
                t = int(ins.op_str.split("#")[-1], 16)
                nm = imp_name(t)
                s += f"  ; {hex(t)}" + (f" {nm}" if nm else "")
            L.append(f"  {hex(va)}: {s}")
        except Exception as ex:
            L.append(f"  {hex(va)}: <{ex}>")
        va += 4; off += 4

def find_refs(target):
    hits = []
    va = 0x100000000
    while va < 0x100360000:
        ap = adrp_page(u32(va), va)
        if ap:
            rd, page = ap
            for k in range(1, 7):
                w2 = u32(va + 4 * k)
                hit = None
                if (w2 & 0xFFC00000) == 0xF9400000:
                    rn = (w2 >> 5) & 0x1F
                    if rn == rd and page + (((w2 >> 10) & 0xFFF) << 3) == target:
                        hit = va
                elif (w2 & 0xFF800000) in (0x91000000, 0x91400000):
                    rn = (w2 >> 5) & 0x1F; rd2 = w2 & 0x1F
                    if rn == rd and rd2 == rd:
                        imm12 = (w2 >> 10) & 0xFFF
                        if w2 & 0x400000: imm12 <<= 12
                        if page + imm12 == target: hit = va
                if hit is not None:
                    hits.append(hit); break
                if (w2 & 0xFF800000) in (0x91000000, 0x91400000) or (w2 & 0xFFC00000) == 0xF9400000:
                    break
        va += 4
    return hits

def enclosing_fn(site, back=0x4000):
    va = site
    while va > site - back:
        w = u32(va)
        if w in (0xD503233F, 0xD503237F):   # pacibsp / paciasp
            return va
        va -= 4
    return None

# ---- [3] crypto stub callers ------------------------------------------
KEYWORDS = ("SecKeyVerifySignature", "SecKeyCreateWithData", "SecKeyCreateWithAttributes",
            "SecKeyCopyPublicKey", "SecKeyCopyExternalRepresentation", "SecKeyCreateSignature",
            "ccec_verify", "ccrsa_verify", "cchybridsig_verify", "SecCertificateCreateWithData",
            "SecTrustEvaluate", "SecKeyCreateRandomKey")
for a, n in sorted(interesting.items(), key=lambda t: t[1]):
    if not any(k in n for k in KEYWORDS): continue
    callers = []
    va = 0x100000000
    while va < 0x100360000:
        w = u32(va)
        if (w & 0xFC000000) == 0x94000000:
            off = ((w & 0x03FFFFFF) << 2)
            if off & 0x08000000: off -= 0x10000000
            if va + off == a:
                callers.append(va)
        va += 4
    L.append(f"[3] {n} stub {hex(a)} callers: {[hex(c) for c in callers][:8]}")
    for c in callers[:3]:
        fn = enclosing_fn(c, back=0x6000)
        L.append(f"[3]   caller {hex(c)} enclosing {hex(fn) if fn else None}")
        win(f"[3] {n} @ {hex(c)}", max(c - 0x70, 0x100000000), c + 0x50)

# ---- [4] kSecAttr* data refs ------------------------------------------
L.append("[4] kSecAttr / key-data import refs:")
for slot, name in sorted(GB.items(), key=lambda t: str(t[1])):
    if not isinstance(name, str): continue
    if not any(k in name for k in ("kSecAttrKeyType", "kSecAttrKeyClass", "kSecAttrKeySizeInBits",
                                   "kSecAttrIsPermanent", "kSecAttrApplicationTag",
                                   "kSecAttrCanSign", "kSecAttrCanVerify")):
        continue
    refs = find_refs(slot)
    if refs:
        L.append(f"  {name} slot {hex(slot)} refs: {[hex(r) for r in refs][:6]}")
        for r in refs[:2]:
            win(f"[4] {name} @ {hex(r)}", max(r - 0x50, 0x100000000), r + 0x60)

# ---- [5] createTunnel1ActivationInfo head ------------------------------
refs = find_refs(0x1003f7528)
if refs:
    fn = enclosing_fn(min(refs), back=0x8000)
    L.append(f"[5] Tunnel1-log refs {[hex(r) for r in refs]} enclosing {hex(fn) if fn else None}")
    if fn:
        win("[5] createTunnel1ActivationInfo head", fn, fn + 0x600)

out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate53-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    if ln.startswith("[1]") or ln.startswith("  0x1003d") or ln.startswith("[2]") or ln.startswith("[3]") or ln.startswith("[4]") or ln.startswith("[5]"):
        print(ln[:420])
