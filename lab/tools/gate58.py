"""gate58 — window the verify/import dispatch cluster + the lone SecKeyVerifySignature caller

Key sites from gate57:
  SecKeyVerifySignature     caller 0x1002e8f18
  ccec_verify               caller 0x1003424fc
  ccrsa_verify_pkcs1v15     caller 0x100342284
  cchybridsig_verify        caller 0x100341f34
  ccec_import_pub           callers 0x100342490, 0x100342708
  ccec_compressed_x962_import 0x100342898
  ccrsa_import_pub          0x10034225c
  cchybridsig_import_pubkey 0x100341f0c
  ccec_compact_import_pub   0x10033f01c   <-- pre-OLLM, likely serverKP importer
  SecKeyCreateWithData      8 callers
  SecKeyCreateRSAPublicKey  0x1002e99d8

Window each caller ±0x100, mark length checks (0x55=85, 0x41=65, 0x40=64, 0x21=33).
"""
import pathlib, struct, sys
sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M, capstone, fixups

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN)); data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN); md.skipdata = True
L = []

def u32(va):
    try: return struct.unpack_from("<I", data, m.vm_to_off(va))[0]
    except Exception: return 0
def qword(va):
    try: return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception: return 0
def dec(v): return None if (v >> 62) & 1 else (v & 0xFFFFFFFF) | 0x100000000
def cstr(va, n=140):
    try:
        o = m.vm_to_off(va); e = data.index(b"\x00", o); return data[o:e][:n].decode("utf-8", "replace")
    except Exception: return ""
def adrp_page(w, pc):
    if (w & 0x9F000000) != 0x90000000: return None
    rd = w & 0x1F
    immhi = (w >> 5) & 0x7FFFF
    immlo = (w >> 29) & 0x3
    imm = (immhi << 2) | immlo
    if imm & 0x100000: imm -= 0x200000
    return rd, (pc & ~0xFFF) + (imm << 12)

def enclosing_fn(site, back=0x8000):
    va = site
    while va > site - back:
        w = u32(va)
        if w in (0xD503233F, 0xD503237F):
            return va
        va -= 4
    return None

def dstr_cfs(v):
    try:
        s = fixups.cfstring_at(v)
        if s: return s
    except Exception: pass
    s = cstr(v, 70)
    if s and all(32 <= ord(c) < 127 for c in s[:40]) and len(s) > 2: return s
    return None
GB = dict(fixups.got_binds())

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
            if mn in ("cmp", "subs") and len(ops) > 1 and ops[1].startswith("#"):
                try:
                    imm = int(ops[1][1:], 16)
                    if imm in (0x21, 0x41, 0x55, 33, 65, 85, 0x38, 56, 0x40, 64, 0x100, 256, 0x120, 288, 0x200, 512, 0xfc00, 64512, 0x400, 1024, 0x1000, 4096):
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
                s += f"  ; {ins.op_str}"
            L.append(f"  {hex(va)}: {s}")
        except Exception as ex:
            L.append(f"  {hex(va)}: <{ex}>")
        va += 4; off += 4

SITES = [
    ("SecKeyVerifySignature", 0x1002e8f18),
    ("ccec_compact_import_pub", 0x10033f01c),
    ("cchybridsig_import_pubkey", 0x100341f0c),
    ("cchybridsig_verify", 0x100341f34),
    ("ccrsa_import_pub", 0x10034225c),
    ("ccrsa_verify", 0x100342284),
    ("ccec_import_pub_1", 0x100342490),
    ("ccec_verify", 0x1003424fc),
    ("ccec_import_pub_2", 0x100342708),
    ("ccec_compressed_x962_import", 0x100342898),
    ("SecKeyCreateRSAPublicKey", 0x1002e99d8),
    ("SecKeyCreateWithData_1", 0x1002e9bc4),
    ("SecKeyCreateWithData_2", 0x1002fa540),
    ("SecKeyCreateWithData_3", 0x100305f6c),
    ("SecKeyCreateWithData_4", 0x1003064cc),
    ("SecKeyCreateWithData_5", 0x100322494),
    ("SecKeyCreateWithData_6", 0x100330310),
    ("SecKeyCreateWithData_7", 0x1003319b0),
    ("SecKeyCreateWithData_8", 0x1003330b8),
]

for name, site in SITES:
    fn = enclosing_fn(site)
    L.append(f"\n######## {name} site {hex(site)} enclosing_fn={hex(fn) if fn else '?'}")
    # window a good chunk: from enclosing fn start (or site-0x100) to site+0x60
    start = max((fn if fn else site - 0x100), site - 0x180)
    win(f"{name} @ {hex(site)}", start, site + 0x60)

out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate58-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    if ln.startswith("########"):
        print(ln[:200])
