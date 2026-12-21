"""gate47 — CORRECT adrp decode ((immhi<<2)|immlo, sign-extend 21b)
 find: selref loads of 0x1003fddd8 generateSession:, 0x1003fe2b0
 setActivationSessionClientName:, cfstring 0x1003f7648; window-decode sites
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

# sanity: capstone cross-check on 10 random adrp
ok = bad = 0
va = 0x100328d00
while va < 0x100329000:
    w = u32(va)
    ap = adrp_page(w, va)
    if ap:
        ins = next(iter(md.disasm(data[m.vm_to_off(va):m.vm_to_off(va)+4], va)), None)
        if ins and ins.mnemonic == "adrp":
            cap = int(ins.op_str.split(", #")[1], 16)
            if cap == ap[1]: ok += 1
            else: bad += 1; L.append(f"[sanity] {hex(va)} mine={hex(ap[1])} cap={hex(cap)}")
    va += 4
L.append(f"[sanity] adrp ok={ok} bad={bad}")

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
                try: s += f" '{cstr(v, 70)}'"
                except Exception: pass
            if mn == "ldr" and "#0x" in ins.op_str and len(ops) > 1:
                try:
                    base = ops[1].split("[")[1].split(",")[0].strip()
                    imm = int(ops[1].split("#")[1].split("]")[0], 16)
                    if base in regs:
                        slot = regs[base] + imm; s += f"  ; [{hex(slot)}]"
                        d = dec(qword(slot))
                        if d:
                            t = cstr(d, 70)
                            if t: s += f" -> '{t}'"
                except Exception: pass
            if mn.startswith("b") and "#" in ins.op_str and mn != "bl":
                s += f"  -> {ins.op_str.split('#')[-1]}"
            if mn == "bl":
                s += f"  ; {hex(int(ins.op_str.split('#')[-1], 16))}"
            L.append(f"  {hex(va)}: {s}")
        except Exception as ex:
            L.append(f"  {hex(va)}: <{ex}>")
        va += 4; off += 4

targets = {0x1003fddd8: "selref generateSession:", 0x1003fe2b0: "selref setActivationSessionClientName:",
           0x1003f7648: "cfstr 'Session creation requested by %@'", 0x1003fde48: "selref handleSessionResponse:"}
# also slot-holding refs: scan qword zone for slots holding cfstr
slots_for_cfstr = []
va = 0x1003c0000
while va < 0x100400000:
    if dec(qword(va)) == 0x1003f7648: slots_for_cfstr.append(va)
    va += 8
L.append(f"[slots] cfstr in slots: {[hex(x) for x in slots_for_cfstr]}")
slot_map = {s: 0x1003f7648 for s in slots_for_cfstr}

sites = []
va = 0x100000000
while va < 0x100360000:
    ap = adrp_page(u32(va), va)
    if ap:
        rd, page = ap
        for k in range(1, 7):
            w2 = u32(va + 4 * k)
            hit = None
            if (w2 & 0xFFC00000) == 0xF9400000:  # LDR X
                rn = (w2 >> 5) & 0x1F
                if rn == rd:
                    s = page + (((w2 >> 10) & 0xFFF) << 3)
                    if s in targets: hit = s
                    elif s in slot_map: hit = s
            elif (w2 & 0xFF800000) in (0x91000000, 0x91400000):  # ADD imm
                rn = (w2 >> 5) & 0x1F; rd2 = w2 & 0x1F
                if rn == rd and rd2 == rd:
                    imm12 = (w2 >> 10) & 0xFFF
                    if w2 & 0x400000: imm12 <<= 12
                    if (page + imm12) in targets: hit = page + imm12
            if hit is not None:
                sites.append((va, hit)); break
            if hit is None and ((w2 & 0xFF800000) in (0x91000000, 0x91400000) or (w2 & 0xFFC00000) == 0xF9400000):
                break  # pattern ended without match
    va += 4
L.append(f"[sites] {[(hex(a), targets.get(b, 'slot '+hex(b))) for a, b in sites]}")
seen = set()
for a, b in sites:
    k = a & ~0xFFF
    if k in seen: continue
    seen.add(k)
    name = targets.get(b, f"slot {hex(b)}")
    win(f"{name} load @ {hex(a)}", a - 0x10, a + 0x60)

out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate47-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    if ln.startswith(("[sanity]", "[slots]", "[sites]")): print(ln[:500])
