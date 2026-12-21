"""gate41 — fixed: f selector bytes, ActivationState cfstring, PAC table decode, stub map"""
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
def dec48(v): return v & 0xFFFFFFFFFFFF

# (a) selector bytes
o = m.vm_to_off(0x1003C5CA0)
L.append("[a] bytes 0x1003C5CA0: " + repr(data[o:o+0x85]))
L.append(f"[a] cstr@0x1003C5CCB = '{cstr(0x1003C5CCB)}'")
# (b) cfstring at corrected addr
base = 0x1003F4468
L.append(f"[b] @{hex(base)}: q0={hex(qword(base))} q8={hex(qword(base+8))} q16={hex(qword(base+16))} q24={qword(base+24)}")
p = dec48(qword(base + 16))
if 0x100000000 <= p < 0x100500000: L.append(f"[b] ptr string = '{cstr(p)}'")
try: L.append(f"[b] cfstring_at = {fixups.cfstring_at(base)}")
except Exception as e: L.append(f"[b] cfstring_at err {e}")
# (c) PAC table dump
leaves = []
for va in range(0x1003e3fb0, 0x1003e4700, 8):
    t = dec48(qword(va))
    if 0x100000000 <= t < 0x100360000: leaves.append(t)
leaves = sorted(set(leaves))
L.append(f"[c] {len(leaves)} code ptrs: {[hex(x) for x in leaves]}")
# (d) stub -> import map, step 4
gb = dict(fixups.got_binds())
L.append(f"[d] got_binds size = {len(gb)}, sample = {list(gb.items())[:3]}")
stub_names = {}
for sva in range(0x10034f000, 0x100351000, 4):
    try:
        w = struct.unpack_from("<I", data, m.vm_to_off(sva))[0]
        # adrp xN: 1xx10000 (bits31=1, 28-24 = 10000) -> op 10000 for adrp: (w>>23)&0x1FF == 0b101000000? use capstone instead
        ins = next(iter(md.disasm(data[m.vm_to_off(sva):m.vm_to_off(sva)+4], sva)), None)
        if not ins or ins.mnemonic != "adrp": continue
        regs = {ins.op_str.split(",")[0].strip(): int(ins.op_str.split(",")[1].strip()[1:], 16)}
        for k in range(1, 5):
            i2 = next(iter(md.disasm(data[m.vm_to_off(sva+4*k):m.vm_to_off(sva+4*k)+4], sva+4*k)), None)
            if not i2 or i2.mnemonic != "ldr" or "[x" not in i2.op_str: continue
            b2 = i2.op_str.split("[")[1].split(",")[0].strip()
            if b2 in regs:
                imm = int(i2.op_str.split("#")[1].split("]")[0], 16)
                got = regs[b2] + imm
                nm = gb.get(got)
                if nm: stub_names[sva] = nm
                break
    except Exception: pass
interesting = {s: n for s, n in stub_names.items() if any(k in n for k in ("SecKey", "ccrsa", "ccec", "cchybrid", "CMS", "SecTrust", "SecCertificate", "SecPolicy"))}
L.append(f"[d] mapped {len(stub_names)} stubs; interesting: {[(hex(s), n) for s, n in sorted(interesting.items())]}")
# bl-scan for interesting stubs
targets = set(interesting)
callers = {t: [] for t in targets}
va = 0x100000000
while va < 0x100360000:
    w = struct.unpack_from("<I", data, m.vm_to_off(va))[0]
    if (w >> 26) == 0b100101:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000: imm -= 0x4000000
        t = va + (imm << 2)
        if t in targets: callers[t].append(va)
    va += 4
L.append("[d] callers:")
for t in sorted(callers):
    if callers[t]: L.append(f"    {interesting[t]} <- {[hex(c) for c in callers[t]]}")
# harvest leaves
def harvest(a, b):
    bls, strs, va = set(), set(), a
    regs = {}
    while va < b:
        try:
            ins = next(iter(md.disasm(data[m.vm_to_off(va):m.vm_to_off(va)+4], va)), None)
            if not ins: va += 4; continue
            ops = [o.strip() for o in ins.op_str.split(",")]
            if ins.mnemonic == "bl": bls.add(int(ins.op_str.split("#")[-1], 16))
            if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            if ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") and regs.get(ops[0]) is not None:
                v2 = regs[ops[0]] + int(ops[2][1:], 16)
                try:
                    oo = m.vm_to_off(v2); s = data[oo:data.index(b"\x00", oo)][:90].decode("utf-8", "replace")
                    if s and all(32 <= ord(c) < 127 for c in s) and len(s) > 3: strs.add(s)
                except Exception: pass
        except Exception: pass
        va += 4
    return bls, strs
callset = set(c for v in callers.values() for c in v)
L.append("[c] leaf detail:")
for lf in leaves:
    bls, strs = harvest(lf, lf + 0x500)
    hit = bls & targets
    c_in = [c for c in callset if lf <= c < lf + 0x500]
    if hit or c_in:
        L.append(f"    leaf {hex(lf)}: bl={sorted(hex(x) for x in bls)} strs={sorted(strs)[:8]}")
out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate41-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:500])
