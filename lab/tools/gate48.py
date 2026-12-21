"""gate48 — callers of session stubs + session-creation log site context"""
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

stubs = {0x100350760: "generateSession:", 0x100351ac0: "setActivationSessionClientName:",
         0x100350920: "handleSessionResponse:", 0x100351a20: "session getter",
         0x100350a80: "bl-target-in-generateSession"}
callers = {t: [] for t in stubs}
va = 0x100000000
while va < 0x100360000:
    w = u32(va)
    if (w >> 26) == 0b100101:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000: imm -= 0x4000000
        t = va + (imm << 2)
        if t in callers: callers[t].append(va)
    va += 4
for t in sorted(callers):
    if callers[t]:
        L.append(f"[callers] {stubs[t]} @{hex(t)} <- {[hex(c) for c in callers[t]]}")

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

# log site context
win("log site 'Session creation requested'", 0x10032bdc0, 0x10032be60)
# caller windows
seen = set()
for t in sorted(callers):
    for c in callers[t]:
        k = c & ~0xFFF
        if k in seen: continue
        seen.add(k)
        win(f"caller {stubs[t]} @ {hex(c)}", c - 0x40, c + 0x30)

out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate48-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    if ln.startswith("[callers]"): print(ln[:600])
