"""gate54 — fixed stub map, import callers w/ length checks, async handshake blocks

[1] fixed stub scan: (u32(va+4) & 0xFFC003FF) == 0xF9400210  (parenthesize!)
[2] callers of import/verify functions -> annotated windows
    (ccec_*_import_pub / ccrsa_import_pub / cchybridsig_import_pubkey /
     SecKeyCreateWithData / SecKeyVerifySignature / ccec_verify /
     ccrsa_verify_pkcs1v15_allowshortsigs / cchybridsig_verify_prehashed)
    -> look for cmp #0x55 (85) / #0x41 (65) / #0x21 (33) length checks (serverKP format)
[3] decode async blocks: 0x100329a7c..0x100329cc4 and 0x100329cc4..0x100329f00
    (HandshakeResponseMessage + serverKP processing)
[4] find bl to handleSessionResponse: (0x1003292c4) from createTunnel1ActivationInfo fn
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

GB = dict(fixups.got_binds())

# ---- [1] fixed stub map -------------------------------------------------
stubs = {}
va = 0x100000000
while va < 0x100360000 - 12:
    w = u32(va)
    if (w & 0x9F00001F) == 0x90000010 and (u32(va + 4) & 0xFFC003FF) == 0xF9400210 and u32(va + 8) == 0xD61F0200:
        ap = adrp_page(w, va)
        if ap:
            rd, page = ap
            w2 = u32(va + 4)
            slot = page + (((w2 >> 10) & 0xFFF) << 3)
            name = GB.get(slot)
            if name:
                stubs[va] = name
    va += 4
L.append(f"[1] stubs mapped: {len(stubs)}")
TARGETS = ("ccec_compressed_x962_import_pub", "ccec_compact_import_pub", "ccec_import_pub",
           "ccrsa_import_pub", "cchybridsig_import_pubkey", "SecKeyCreateWithData",
           "SecKeyVerifySignature", "ccec_verify", "ccrsa_verify_pkcs1v15_allowshortsigs",
           "cchybridsig_verify_prehashed_with_context", "SecKeyCreateRSAPublicKey",
           "ccec_verify_composite", "SecKeyCopyExternalRepresentation",
           "ccec_compressed_x962_export_pub", "SecKeyCreateSignature", "SecKeyRawSign")
crypto = {a: n for a, n in stubs.items() if any(n.endswith(t) or n == "_" + t for t in TARGETS)}
L.append(f"[1] target stubs ({len(crypto)}): " + ", ".join(f"{hex(a)}={n}" for a, n in sorted(crypto.items(), key=lambda t: t[1])))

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

def win(label, a, b, mark_len=True):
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
            if mn in ("cmp", "subs") and len(ops) > 1 and ops[1].startswith("#"):
                try:
                    imm = int(ops[1][1:], 16)
                    if mark_len and imm in (0x21, 0x41, 0x55, 33, 65, 85, 0x38, 56, 0x40, 64, 0x100, 256, 0x120, 288):
                        s += f"  ; LEN? {imm}"
                except Exception: pass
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

def enclosing_fn(site, back=0x6000):
    va = site
    while va > site - back:
        w = u32(va)
        if w in (0xD503233F, 0xD503237F):
            return va
        va -= 4
    return None

# ---- [2] callers --------------------------------------------------------
for a, n in sorted(crypto.items(), key=lambda t: t[1]):
    callers = []
    va = 0x100000000
    while va < 0x100360000:
        w = u32(va)
        if (w & 0xFC000000) == 0x94000000:
            off = (w & 0x03FFFFFF) << 2
            if off & 0x08000000: off -= 0x10000000
            if va + off == a:
                callers.append(va)
        va += 4
    L.append(f"[2] {n} callers: {[hex(c) for c in callers][:12]}")
    for c in callers[:5]:
        fn = enclosing_fn(c)
        L.append(f"[2]   {hex(c)} in {hex(fn) if fn else '?'}")
        win(f"[2] {n} @ {hex(c)}", max(c - 0x90, 0x100000000), c + 0x30)

# ---- [3] async handshake blocks ----------------------------------------
win("[3] block1 0x100329a7c", 0x100329a7c, 0x100329cc4)
win("[3] block2 0x100329cc4", 0x100329cc4, 0x100329f40)

# ---- [4] who calls handleSessionResponse: ------------------------------
callers = []
va = 0x100000000
while va < 0x100360000:
    w = u32(va)
    if (w & 0xFC000000) == 0x94000000:
        off = (w & 0x03FFFFFF) << 2
        if off & 0x08000000: off -= 0x10000000
        if va + off == 0x1003292c4:
            callers.append(va)
    va += 4
L.append(f"[4] handleSessionResponse: direct bl callers: {[hex(c) for c in callers]}")

out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate54-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    if ln.startswith("[1]") or ln.startswith("[2]") or ln.startswith("[4]"):
        print(ln[:420])
