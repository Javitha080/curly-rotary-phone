"""gate39 — validate worker full decode + flattened verifier call harvest
 (1) cstr 0x1003C5D4B (f selector), cfstring 0x1003F4458 (ActivationState key)
 (2) validate worker 0x10032a164-0x10032a3c0 (arg mapping, nil-session path, success/fail)
 (3) harvest: bl targets + adrp/cfstring loads + GOT binds inside _mbdz5ztWyQD 0x100340d54-0x100340ea8
     and second flattened fn 0x100340ea8-0x100341100
 (4) binary imports matching SecKey/CC*/xpc/Sec/verify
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
                        slot = regs[base] + imm; s += f"  ; [{hex(slot)}]"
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

# (1) resolves
L.append(f"[1] f selref target cstr @0x1003C5D4B = '{cstr(0x1003C5D4B)}'")
L.append(f"[1] cfstring 0x1003F4458 = {cf(0x1003F4458)}")
# (2) worker
win("validate worker block", 0x10032a164, 0x10032a3c0)
# (3) harvest flattened fns
def harvest(a, b, tag):
    bls, strs, va = set(), set(), a
    regs = {}
    while va < b:
        try:
            ins = next(iter(md.disasm(data[m.vm_to_off(va):m.vm_to_off(va)+4], va)), None)
            if not ins: va += 4; continue
            ops = [o.strip() for o in ins.op_str.split(",")]
            if ins.mnemonic == "bl":
                bls.add(int(ins.op_str.split("#")[-1], 16))
            if ins.mnemonic in ("adrp", "adr") and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            if ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") and ops[0] in regs:
                v = regs[ops[0]] + int(ops[2][1:], 16)
                t = dstr(v)
                if t and len(t) > 1: strs.add((hex(v), t))
        except Exception: pass
        va += 4
    L.append(f"[3] {tag} bl targets: {[hex(x) for x in sorted(bls)]}")
    L.append(f"[3] {tag} strings: {sorted(strs)}")
harvest(0x100340d54, 0x100340ea8, "_mbdz5ztWyQD")
harvest(0x100340ea8, 0x100341180, "fn2")
# (4) imports of interest
im = fixups.imports()
for va, nm in sorted(im.items()):
    if any(k in nm for k in ("SecKey", "SecCertificate", "SecTrust", "CCBool", "CCCrypt", "ccrsa", "ccec", "CMS", "xpc_", "verify", "Verify")):
        L.append(f"[4] import {hex(va)} {nm}")
out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate39-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    if ln.startswith("[1]") or ln.startswith("[4]") or "strings:" in ln or "bl targets" in ln:
        print(ln)
