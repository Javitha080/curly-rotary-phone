"""gate46 — decode session machinery IMPs + find objc_msgSend call sites
 (1) windows: generateSession: 0x100328d08, session getter 0x100328e60,
     handleSessionResponse: 0x1003292c4, setActivationSessionClientName: 0x1003380bc
 (2) selref-load scan: adrp+ldr computing selref VA (0x1003fddd8 generateSession:,
     0x1003fe2b0 setActivationSessionClientName:) then following 8 insns
 (3) wide adrp+add ref scan for 'Session creation requested by %@' cfstring
     0x1003f7648 across 0x100000000-0x1003f0000 (incl. lsl#12 add)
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
    imm = (immhi | (immlo << 19))
    if imm & 0x100000: imm -= 0x200000
    return rd, (pc & ~0xFFF) + (imm << 12)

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

# (1) IMP windows
win("generateSession: IMP", 0x100328d08, 0x100328e60)
win("session getter IMP", 0x100328e60, 0x100328f40)
win("handleSessionResponse: IMP head", 0x1003292c4, 0x100329400)
win("setActivationSessionClientName: IMP", 0x1003380bc, 0x100338160)

# (2) selref-load scan
selref_targets = {0x1003fddd8: "generateSession:", 0x1003fe2b0: "setActivationSessionClientName:",
                  0x1003fde48: "handleSessionResponse:"}
sites = []
va = 0x100000000
while va < 0x100360000:
    ap = adrp_page(u32(va), va)
    if ap:
        rd, page = ap
        for k in range(1, 7):
            w2 = u32(va + 4 * k)
            if (w2 & 0xFFC00000) == 0xF9400000:
                rn = (w2 >> 5) & 0x1F
                if rn == rd:
                    s = page + (((w2 >> 10) & 0xFFF) << 3)
                    if s in selref_targets:
                        sites.append((va, s))
                    break
            if (w2 & 0xFF800000) == 0x91000000:
                rn = (w2 >> 5) & 0x1F; rd2 = w2 & 0x1F
                if rn == rd and rd2 == rd:
                    imm12 = (w2 >> 10) & 0xFFF
                    if w2 & 0x1000000: imm12 <<= 12
                    if (page + imm12) in selref_targets:
                        sites.append((va, page + imm12))
                    break
    va += 4
L.append(f"[2] selref-load sites: {[(hex(a), selref_targets[b]) for a, b in sites]}")
for a, b in sites:
    win(f"site {selref_targets[b]} @ {hex(a)}", a, a + 0x50)

# (3) wide cfstring ref scan
tgt = 0x1003f7648
hits = []
va = 0x100000000
while va < 0x1003f0000:
    ap = adrp_page(u32(va), va)
    if ap:
        rd, page = ap
        for k in range(1, 7):
            w2 = u32(va + 4 * k)
            if (w2 & 0xFF800000) in (0x91000000, 0x91400000):  # ADD imm (shift 0 or 12)
                rn = (w2 >> 5) & 0x1F; rd2 = w2 & 0x1F
                if rn == rd and rd2 == rd:
                    imm12 = (w2 >> 10) & 0xFFF
                    if w2 & 0x400000: imm12 <<= 12
                    if page + imm12 == tgt: hits.append(va)
                    break
            if (w2 & 0xFFC00000) == 0xF9400000:
                rn = (w2 >> 5) & 0x1F
                if rn == rd:
                    s = page + (((w2 >> 10) & 0xFFF) << 3)
                    d = dec(qword(s)) if 0x1003c0000 <= s < 0x100400000 else None
                    if d == tgt: hits.append(va)
                    break
    va += 4
L.append(f"[3] wide refs to cfstring {hex(tgt)}: {[hex(x) for x in hits]}")
for h in hits[:4]:
    win(f"cfstr ref @ {hex(h)}", h - 0x20, h + 0x50)

out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate46-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    if ln.startswith("[2]") or ln.startswith("[3]"): print(ln[:500])
