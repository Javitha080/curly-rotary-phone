"""gate38 — session-route unknowns: key strings, helper semantics, error paths, session entry
 (1) slots 0x1003d1430, 0x1003d1b58, 0x1003d1578 (4th cmd), 0x1003d1010
 (2) helpers: 0x10033a108, 0x10033a1f0 (class checks?), 0x100002480 (truth test?)
 (3) stub 0x100350a40 selector (f) + global 0x1003fb128
 (4) error paths 0x1002e6420 / 0x1002e6474 / 0x1002e64cc / 0x1002e63ac (strings+lines)
 (5) session method entry 0x10032f218-0x10032f490 (arg handling, nonce, client name)
 (6) session block invoke 0x1002e6804 head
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
def dec(v): return None if (v >> 62) & 1 else (v & 0xFFFFFFFF) | 0x100000000
def cf(va):
    try: return fixups.cfstring_at(va)
    except Exception: return None
def dstr(va, d=0):
    if d > 3 or not va: return None
    s = cf(va) or cstr(va, 100)
    if s and len(s) >= 2: return s
    return dstr(dec(qword(va)), d + 1)

def win(label, a, b, note=""):
    L.append(f"\n--- {label} {hex(a)}-{hex(b)} {note}")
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
                t = dstr(v)
                if t: s += f" '{t}'"
            if mn == "ldr" and "[x" in ins.op_str and "#0x" in ins.op_str and len(ops) > 1:
                try:
                    base = ops[1].split("[")[1].split(",")[0].strip()
                    imm = int(ops[1].split("#")[1].split("]")[0], 16)
                    if base in regs:
                        slot = regs[base] + imm; s += f"  ; [{hex(slot)}]={hex(qword(slot))}"
                        t = dstr(dec(qword(slot)))
                        if t: s += f" '{t}'"
                except Exception: pass
            if mn.startswith("b") and "#" in ins.op_str and mn != "bl":
                s += f"  -> {ins.op_str.split('#')[-1]}"
            if mn == "bl":
                s += f"  ; {hex(int(ins.op_str.split('#')[-1], 16))}"
            L.append(f"  {hex(va)}: {s}")
        except Exception as ex:
            L.append(f"  {hex(va)}: <{ex}>")
        va += 4; off += 4

# (1) slots
for va in (0x1003d1430, 0x1003d1b58, 0x1003d1578, 0x1003d1010, 0x1003d1428, 0x1003d1b50, 0x1003d1b60):
    L.append(f"[1] slot {hex(va)} = {hex(qword(va))} '{dstr(dec(qword(va)))}'")
# (2) helpers
win("class-check helper 0x10033a108", 0x10033a108, 0x10033a170)
win("class-check helper 0x10033a1f0", 0x10033a1f0, 0x10033a258)
win("truth test 0x100002480", 0x100002480, 0x1000024e8)
# (3) f() stub + global
win("stub 0x100350a40 (f)", 0x100350a40, 0x100350a70)
L.append(f"[3] global 0x1003fb128 = {hex(qword(0x1003fb128))} -> {dstr(dec(qword(0x1003fb128)))}")
# (4) error paths
win("err 0x1002e63ac (both parsers fail)", 0x1002e63ac, 0x1002e6420)
win("err 0x1002e6420 (x23 falsy)", 0x1002e6420, 0x1002e6474)
win("err 0x1002e6474 (wrong class)", 0x1002e6474, 0x1002e64cc)
win("err 0x1002e64cc (x22 nil)", 0x1002e64cc, 0x1002e6520)
# (5) session entry
win("session method entry", 0x10032f218, 0x10032f490)
# (6) session block invoke
win("session block invoke 0x1002e6804", 0x1002e6804, 0x1002e68d8)
out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate38-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    if ln.startswith("[1]") or ln.startswith("[3]"):
        print(ln)
