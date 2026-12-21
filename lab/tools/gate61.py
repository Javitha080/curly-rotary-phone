"""gate61 — serverKP / HandshakeResponseMessage data-flow

[1] callers of handleSessionResponse: (0x1003292c4)
[2] find_refs to the 4 key const slots (serverKP 0x1003d1b78, HRM 0x1003d1b90,
    SUInfo 0x1003d1b98, FDRBlob 0x1003d1ba0) — both adrp+ldr (slot) and adrp+add (cfstr)
[3] callers of setActivationSessionClientName: 0x1003380bc
[4] callers of createTunnel1ActivationInfo 0x10032aa5c region (who feeds it)
[5] window the block2 continuation 0x100329d44 area (handshake_processor call site)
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
                    if imm in (0x21, 0x41, 0x55, 33, 65, 85, 0x38, 56, 0x40, 64, 0x100, 256, 0x120, 288, 0x200, 512, 0xfc00, 64512, 0x400, 1024, 0x1000, 4096, 0x12d, 301, 0x97, 151, 0x1f, 31, 0x50, 80, 0x58, 88, 0x2fc, 764):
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

# collect bl map
bls = []
va = 0x100000000
while va < 0x100360000:
    w = u32(va)
    if (w & 0xFC000000) == 0x94000000:
        off = (w & 0x03FFFFFF) << 2
        if off & 0x08000000: off -= 0x10000000
        bls.append((va, va + off))
    va += 4

# [1]
t = 0x1003292c4
L.append(f"[1] handleSessionResponse: callers: {[hex(c) for c, x in bls if x == t]}")

# [2] find refs to const slots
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

KEYS = {
    0x1003d1b78: "serverKP",
    0x1003d1b90: "HandshakeResponseMessage",
    0x1003d1b98: "SUInfo",
    0x1003d1ba0: "FDRBlob",
    0x1003d1b58: "ARS",
    0x1003d1430: "ActivationResponseHeaders",
}
for slot, nm in KEYS.items():
    refs = find_refs(slot)
    fns = []
    for r in refs:
        f = enclosing_fn(r)
        fns.append((r, f))
    L.append(f"[2] {nm} @{hex(slot)} refs: {[(hex(r), hex(f) if f else '?') for r, f in fns][:14]}")

# [3]
L.append(f"[3] setActivationSessionClientName: callers: {[hex(c) for c, x in bls if x == 0x1003380bc]}")

# [5] handshake_processor call site window
site = 0x100329d44
fn = enclosing_fn(site)
L.append(f"\n[5] handshake_processor call site {hex(site)} fn={hex(fn) if fn else '?'}")
if fn:
    win("[5] block2 handshake area", max(fn, site - 0x280), site + 0x120)

out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate61-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    if ln.startswith("["):
        print(ln[:600])
