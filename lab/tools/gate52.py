"""gate52 — handshake-response ingest validation + dispatcher ARS check

Question: can the HandshakeResponseMessage (fed via CreateTunnel1ActivationInfoRequest)
be forged so the session's ARS verify key becomes attacker-controlled?
[1] cfstrings: Handshake / Collection / Tunnel1 / ARS-related
[2] got_binds sample + fixed imp_name (stub->GOT->name)
[3] 'Tunnel1 Activation info creation requested by %@' xref -> enclosing fn
    -> head window (Value parse, handleSessionResponse: call, verify calls)
[4] handleSessionResponse: continuation 0x100329460-0x100329840
[5] direct refs to 0x1003ee1e8 'Request contains invalid key: %@' -> dispatcher ctx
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
L.append(f"[got] n={len(GB)} sample={list(GB.items())[:6]}")

def imp_name(t):
    if t in GB: return GB[t]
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
        return GB.get(slot) or GB.get(t)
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

def enclosing_fn(site, back=0x3000):
    va = site
    while va > site - back:
        if u32(va) == 0xD503233F:   # pacibsp
            return va
        va -= 4
    return None

# ---- [1] strings -------------------------------------------------------
for q in ("Handshake", "Collection", "Tunnel1 Activation", "ARS"):
    try:
        hits = fixups.find_cfstrings(q)
    except Exception as e:
        hits = []; L.append(f"[1] {q} err {e}")
    L.append(f"[1] {q!r}: {[(hex(a), s) for a, s in hits][:12]}")

# ---- [3] createTunnel1ActivationInfo enclosing fn ----------------------
targets = [a for a, s in (fixups.find_cfstrings("Tunnel1 Activation info creation") or [])]
for cva in targets:
    refs = find_refs(cva)
    L.append(f"[3] refs to {hex(cva)}: {[hex(x) for x in refs]}")
    if refs:
        fn = enclosing_fn(min(refs))
        L.append(f"[3] enclosing fn @ {hex(fn) if fn else None}")
        if fn:
            win("[3] createTunnel1ActivationInfo head", fn, fn + 0x560)

# ---- [4] handleSessionResponse continuation ----------------------------
win("[4] handleSessionResponse: cont", 0x100329460, 0x100329840)

# ---- [5] dispatcher 'Request contains invalid key' direct refs ---------
refs = find_refs(0x1003ee1e8)
L.append(f"[5] direct refs to cfstring 0x1003ee1e8: {[hex(x) for x in refs]}")
for r in refs[:4]:
    fn = enclosing_fn(r, back=0x4000)
    L.append(f"[5] ref {hex(r)} enclosing fn @ {hex(fn) if fn else None}")
    win(f"[5] dispatcher ctx @ {hex(r)}", max(r - 0x80, 0x100000000), r + 0x80)

out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate52-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    if ln.startswith("[1]") or ln.startswith("[3]") or ln.startswith("[5]") or ln.startswith("[got]"):
        print(ln[:400])
