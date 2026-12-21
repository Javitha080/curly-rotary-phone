"""gate51 — run #3 verify-layer decode: status-code provenance + ARS plumbing

Run #3 reached the REAL crypto gate (session handler, no factory chain):
  -42901  case1: no handshake (session auto-created, no Apple response)
  -42928  case3/5: handshake done, garbage OR our-RSA ARS -> verify ran
  -42023  case4: empty ARS -> bad length
[1] scan __TEXT for movz/movn producing 42901/42928/42023 (+neg) -> sites+ctx
[2] annotated window _mbdz5ztWyQD 0x100340d54..0x100341100 (bl -> import names)
[3] handleSessionResponse: head 0x1003292c4..0x100329460 (handshake ingest)
[4] 'Request contains invalid key' cfstring -> const slots -> code refs -> ctx
    (dispatcher-level ARS required-key check, died before handler entry)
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

# import names (stub VA / GOT slot -> symbol)
try:
    IM = fixups.imports()
except Exception as e:
    IM = {}; L.append(f"[imports] err {e}")
L.append(f"[imports] n={len(IM)} sample={list(IM.items())[:6]}")

def imp_name(t):
    if t in IM: return IM[t]
    try:
        w1 = u32(t)
        if (w1 & 0x9F000000) != 0x90000000: return None
        rd = w1 & 0x1F
        immhi = (w1 >> 5) & 0x7FFFF; immlo = (w1 >> 29) & 0x3
        imm = (immhi << 2) | immlo
        if imm & 0x100000: imm -= 0x200000
        page = (t & ~0xFFF) + (imm << 12)
        w2 = u32(t + 4)
        if (w2 & 0xFFC00000) != 0xF9400000: return None
        if ((w2 >> 5) & 0x1F) != rd: return None
        slot = page + (((w2 >> 10) & 0xFFF) << 3)
        return IM.get(slot)
    except Exception:
        return None

def dstr_cfs(v):
    try:
        s = fixups.cfstring_at(v)
        if s: return s
    except Exception: pass
    s = cstr(v, 70)
    if s and all(32 <= ord(c) < 127 for c in s[:40]) and len(s) > 2: return s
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

# ---- [1] status-constant scan ----------------------------------------
TARGET = {42901, 42928, 42023, -42901, -42928, -42023}
sites = []
va = 0x100000000
while va < 0x100360000:
    w = u32(va)
    rd = w & 0x1F
    if (w & 0xFF80001F) == 0x52800000:            # MOVZ W*
        hw = (w >> 21) & 3
        val = ((w >> 5) & 0xFFFF) << (hw * 16)
        k = 1
        while True:
            w2 = u32(va + 4 * k)
            if (w2 & 0xFF80001F) == 0x72800000 and (w2 & 0x1F) == rd:
                hw2 = (w2 >> 21) & 3
                val = (val & ~(0xFFFF << (hw2 * 16))) | (((w2 >> 5) & 0xFFFF) << (hw2 * 16))
                k += 1
            else:
                break
        sval = val if val < 0x80000000 else val - 0x100000000
        if val in TARGET or sval in TARGET:
            sites.append((va, rd, sval, k))
        va += 4 * k
        continue
    if (w & 0xFF80001F) == 0x12800000:            # MOVN W*
        hw = (w >> 21) & 3
        val = (~(((w >> 5) & 0xFFFF) << (hw * 16))) & 0xFFFFFFFF
        sval = val - 0x100000000
        if val in TARGET or sval in TARGET:
            sites.append((va, rd, sval, 1))
    va += 4
L.append(f"[1] status-const sites ({len(sites)}): " +
         ", ".join(f"{hex(a)}:w{d}={v}" for a, d, v, _ in sites))
for a, d, v, k in sites[:14]:
    win(f"[1] ctx {v} @ {hex(a)}", max(a - 0x50, 0x100000000), a + 4 * k + 0x50)

# ---- [2] _mbdz5ztWyQD window ------------------------------------------
win("[2] _mbdz5ztWyQD head", 0x100340d54, 0x100341100)

# ---- [3] handleSessionResponse: head -----------------------------------
win("[3] handleSessionResponse: head", 0x1003292c4, 0x100329460)

# ---- [4] 'Request contains invalid key' plumbing -----------------------
try:
    cfs = fixups.find_cfstrings("Request contains invalid key")
except Exception as e:
    cfs = []; L.append(f"[4] find_cfstrings err {e}")
L.append(f"[4] cfstrings: {[(hex(a), s) for a, s in cfs]}")
for cva, ctext in cfs:
    slots = []
    sa = 0x1003c0000
    while sa < 0x1003e0000:
        q = qword(sa)
        if q and ((q & 0xFFFFFFFFFFFF) == cva or q == cva):
            slots.append(sa)
        sa += 8
    L.append(f"[4] slots for {hex(cva)}: {[hex(x) for x in slots]}")
    for sl in slots:
        refs = find_refs(sl)
        L.append(f"[4] refs to slot {hex(sl)}: {[hex(x) for x in refs]}")
        for r in refs[:3]:
            win(f"[4] ref ctx @ {hex(r)}", r - 0x40, r + 0x60)

out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate51-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    if ln.startswith("[1] status") or ln.startswith("[4]") or ln.startswith("[imports]"):
        print(ln[:500])
