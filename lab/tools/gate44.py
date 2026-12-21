"""gate44 — fixed ref finding: slot-based cfstring refs + wide methlist scan
 (1) scan const qword zone for values == target cfstring -> slot VAs
 (2) adrp+ldr code scan for those slots (and adrp+add direct)
 (3) wide methlist scan 0x100000000-0x1003e0000 for selrefs of interest
 (4) BL-scan callers of found IMPs + window decode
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
def s32(u): return u - 0x100000000 if u & 0x80000000 else u

# (1) slots holding target cfstrings
targets = {0x1003f7648: "'Session creation requested by %@'",
           0x1003f4b68: "'BlockInvalidSession'"}
slots = {t: [] for t in targets}
va = 0x1003c0000
while va < 0x100400000:
    v = qword(va)
    d = dec(v)
    if d in targets:
        slots[d].append(va)
    va += 8
for t, sl in slots.items():
    L.append(f"[1] slots -> {targets[t]} {hex(t)}: {[hex(x) for x in sl]}")

# (2) adrp+ldr / adrp+add code refs
slot_set = {s for sl in slots.values() for s in sl}
code_refs = {t: [] for t in targets}
va = 0x100000000
while va < 0x100360000:
    w = u32(va)
    if (w & 0x9F000000) == 0x90000000:  # ADRP
        rd = w & 0x1F
        imm = ((w >> 5) & 0x7FFFF)
        if imm & 0x40000: imm -= 0x80000
        page = (va & ~0xFFF) + (imm << 12)
        for k in range(1, 7):
            w2 = u32(va + 4 * k)
            if (w2 & 0xFF800000) == 0x91000000:  # ADD imm
                rn = (w2 >> 5) & 0x1F; rd2 = w2 & 0x1F
                if rn == rd and rd2 == rd:
                    imm12 = (w2 >> 10) & 0xFFF
                    if w2 & 0x1000000: imm12 <<= 12
                    t = page + imm12
                    if t in targets: code_refs[t].append(va)
                    break
            if (w2 & 0xFFC00000) == 0xF9400000:  # LDR imm 64
                rn = (w2 >> 5) & 0x1F; rd2 = w2 & 0x1F
                if rn == rd:
                    imm12 = ((w2 >> 10) & 0xFFF) << 3
                    s = page + imm12
                    if s in slot_set:
                        for t in targets:
                            if s in slots[t]:
                                code_refs[t].append(va)
                    break
    va += 4
for t, r in code_refs.items():
    L.append(f"[2] code refs {targets[t]}: {[hex(x) for x in r]}")

# (3) wide methlist scan
selrefs = {0x1003fddd8: "generateSession:", 0x1003fe2b0: "setActivationSessionClientName:",
           0x1003fd808: "session(a)", 0x1003fe288: "session(b)",
           0x1003fde48: "handleSessionResponse:", 0x1003fdc38: "createTunnel1SessionInfo..."}
imp_of = {}
va = 0x100000000
while va < 0x1003e0000:
    v = u32(va)
    tgt = (va + s32(v)) & 0xFFFFFFFF
    if tgt in selrefs:
        imp = ((va + 8) + s32(u32(va + 8))) & 0xFFFFFFFF
        imp_of.setdefault(selrefs[tgt], []).append((va, imp))
    va += 4
for k, v in imp_of.items():
    L.append(f"[3] {k}: {[(hex(a), hex(b)) for a, b in v]}")

# (4) BL-scan callers
targets2 = {b for v in imp_of.values() for _, b in v}
callers = {t: [] for t in targets2}
va = 0x100000000
while va < 0x100360000:
    w = u32(va)
    if (w >> 26) == 0b100101:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000: imm -= 0x4000000
        t = va + (imm << 2)
        if t in targets2: callers[t].append(va)
    va += 4
rev = {}
for k, v in imp_of.items():
    for _, b in v: rev[b] = k
for t in sorted(callers):
    if callers[t]:
        L.append(f"[4] {rev.get(t, hex(t))} imp {hex(t)} <- {[hex(c) for c in callers[t]]}")

# window decode of ref sites and callers
def win(label, a, b):
    L.append(f"\n--- {label} {hex(a)}-{hex(b)}")
    off = m.vm_to_off(a); va2 = a; regs = {}
    while va2 < b:
        try:
            ins = next(iter(md.disasm(data[off:off+4], va2)), None)
            if not ins: va2 += 4; off += 4; continue
            s = f"{ins.mnemonic} {ins.op_str}"; ops = [o.strip() for o in ins.op_str.split(",")]
            mn = ins.mnemonic
            if mn in ("adrp", "adr") and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            if mn == "add" and len(ops) > 2 and ops[2].startswith("#0x") and ops[0] in regs:
                v = regs[ops[0]] + int(ops[2][1:], 16); s += f"  ; {hex(v)}"
                try: s += f" '{cstr(v, 60)}'"
                except Exception: pass
            if mn == "ldr" and "#0x" in ins.op_str and len(ops) > 1:
                try:
                    base = ops[1].split("[")[1].split(",")[0].strip()
                    imm = int(ops[1].split("#")[1].split("]")[0], 16)
                    if base in regs:
                        slot = regs[base] + imm; s += f"  ; [{hex(slot)}]"
                        d = dec(qword(slot))
                        if d:
                            try: s += f" '{cstr(d, 60)}'"
                            except Exception: pass
                except Exception: pass
            if mn.startswith("b") and "#" in ins.op_str and mn != "bl":
                s += f"  -> {ins.op_str.split('#')[-1]}"
            if mn == "bl":
                s += f"  ; {hex(int(ins.op_str.split('#')[-1], 16))}"
            L.append(f"  {hex(va2)}: {s}")
        except Exception as ex:
            L.append(f"  {hex(va2)}: <{ex}>")
        va2 += 4; off += 4

seen = set()
for t, r in code_refs.items():
    for c in r:
        k = c & ~0xFFF
        if k in seen: continue
        seen.add(k)
        win(f"ref {targets[t]} @ {hex(c)}", c - 0x30, c + 0x60)
for t in sorted(callers):
    for c in callers[t][:3]:
        win(f"caller {rev.get(t, '')} {hex(c)}", c - 0x10, c + 0x80)

out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate44-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    if ln.startswith(("[1]", "[2]", "[3]", "[4]")): print(ln[:400])
