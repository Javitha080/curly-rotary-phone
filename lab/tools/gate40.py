"""gate40 — f selector bytes + ActivationState key + flattened dispatcher leaves + verify callers
 (a) raw 0x1003C5D20-0x1003C5D80 + selref raw 0x1003fde90
 (b) cfstring manual parse 0x1003F4458
 (c) dump qwords 0x1003e3fb0-0x1003e4700 (dispatch table) -> code ptrs -> leaf harvest
 (d) stub->import map (stub zone) for verify-ish imports + full bl-scan of their callers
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

# (a) bytes + selref
o = m.vm_to_off(0x1003C5D20)
L.append("[a] bytes 0x1003C5D20+: " + repr(data[o:o+0x60]))
L.append(f"[a] selref 0x1003fde90 raw = {hex(qword(0x1003fde90))} -> {hex((qword(0x1003fde90)&0xFFFFFFFF)|0x100000000)}")
# (b) cfstring manual: struct {isa, flags, ptr, length}
base = 0x1003F4458
L.append(f"[b] cfstr struct @{hex(base)}: isa={hex(qword(base))} flags={hex(qword(base+8))} ptr={hex(qword(base+16))} len={qword(base+24)}")
p = dec(qword(base + 16))
if p: L.append(f"[b] string = '{cstr(p)}'")
# (c) dispatch table dump
L.append("[c] table qwords 0x1003e3fb0-0x1003e4700 (code-range only):")
leaves = []
for va in range(0x1003e3fb0, 0x1003e4700, 8):
    v = qword(va)
    t = dec(v)
    if t and 0x100000000 <= t < 0x100360000:
        leaves.append(t)
leaves = sorted(set(leaves))
L.append(f"[c] {len(leaves)} unique code ptrs: {[hex(x) for x in leaves]}")

def harvest(a, b):
    bls, strs, va = set(), set(), a
    regs = {}
    while va < b:
        try:
            ins = next(iter(md.disasm(data[m.vm_to_off(va):m.vm_to_off(va)+4], va)), None)
            if not ins: va += 4; continue
            ops = [o.strip() for o in ins.op_str.split(",")]
            if ins.mnemonic == "bl": bls.add(int(ins.op_str.split("#")[-1], 16))
            if ins.mnemonic in ("adrp",) and len(ops) > 1 and ops[1].startswith("#0x"):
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

# leaf harvest: window 0x500 from each leaf start
INTEREST = ("SecKey", "ccrsa", "ccec", "cchybrid", "0x10034f")
L.append("[c] leaf harvests (bl to import stubs / interesting):")
# first map stub zone -> import names
gb = dict(fixups.got_binds())
stub_names = {}
for sva in range(0x10034f000, 0x100351000, 0x10):
    try:
        ins = next(iter(md.disasm(data[m.vm_to_off(sva):m.vm_to_off(sva)+4], sva)), None)
        if not ins or ins.mnemonic != "adrp": continue
        # find ldr from same reg with got page
        regs = {ins.op_str.split(",")[0].strip(): int(ins.op_str.split(",")[1].strip()[1:], 16)}
        for k in range(1, 5):
            i2 = next(iter(md.disasm(data[m.vm_to_off(sva+4*k):m.vm_to_off(sva+4*k)+4], sva+4*k)), None)
            if not i2: continue
            if i2.mnemonic == "ldr" and "[x" in i2.op_str:
                b2 = i2.op_str.split("[")[1].split(",")[0].strip()
                if b2 in regs:
                    imm = int(i2.op_str.split("#")[1].split("]")[0], 16)
                    got = regs[b2] + imm
                    nm = gb.get(got)
                    if nm: stub_names[sva] = nm
                    break
    except Exception: pass
interesting_stubs = {s: n for s, n in stub_names.items() if any(k in n for k in ("SecKey", "ccrsa", "ccec", "cchybrid", "CMS", "SecTrust", "SecCertificate"))}
L.append(f"[d] verify-ish stubs: {[(hex(s), n) for s, n in sorted(interesting_stubs.items())]}")
# bl-scan whole text for these stubs
targets = set(interesting_stubs)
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
L.append("[d] callers of verify-ish stubs:")
for t in sorted(callers):
    if callers[t]:
        L.append(f"    {interesting_stubs[t]} @{hex(t)} <- {[hex(c) for c in callers[t]]}")
# harvest leaves that contain those callers
callset = set(c for v in callers.values() for c in v)
for lf in leaves:
    bls, strs = harvest(lf, lf + 0x500)
    hit = bls & targets
    c_in = [c for c in callset if lf <= c < lf + 0x500]
    if hit or c_in or (strs and any(any(k in s for k in ("ignature", "alid", "session")) for s in strs)):
        L.append(f"[c] leaf {hex(lf)}: bl={sorted(hex(x) for x in bls)} strs={sorted(strs)[:6]} callers_in={[hex(x) for x in c_in]}")
out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate40-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    if ln.startswith(("[a]", "[b]")) or "verify-ish" in ln or "leaf" in ln or "callers" in ln:
        print(ln[:400])
