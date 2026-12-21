"""B1 step2 -- resolve the deviceIRKData/edPKData objc stubs and their callers,
and dump the 5 genuine FLAGS_UNUSED subs sites in full context.

Evidence: lab/logs/b1_step2.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import macho_tool as M  # noqa: E402

BIN24 = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled"
    r"\24B156-remote\24B156__iPhone13,2_3\usr\libexec\rapportd")
m = M.MachO(str(BIN24))
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True

LOG = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\b1_step2.txt")
lines = []


def log(s=""):
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8", errors="replace")


def dis(va, n):
    out = []
    for k in range(n):
        o = m.vm_to_off(va + 4 * k)
        if o is None:
            out.append("    %#x: <gap>" % (va + 4 * k))
            continue
        g = list(md.disasm(m.data[o:o + 4], va + 4 * k, count=1))
        if not g:
            out.append("    %#x: .long" % (va + 4 * k))
            continue
        i = g[0]
        ann = ""
        if i.mnemonic == "bl":
            try:
                t = int(i.op_str.lstrip("#"), 16)
                nm = (m.stub_name(t) if m.section_of(t) in
                      ("__TEXT,__stubs", "__TEXT,__auth_stubs") else None)
                ann = "  ; -> %s %s" % (hex(t), nm or m.symbol_at(t) or "")
            except ValueError:
                pass
        out.append("    %#x: %-8s %s%s" % (va + 4 * k, i.mnemonic, i.op_str, ann))
    return out


# ---- 1. locate selector addresses in __objc_methname ----
MN = next(s for s in m.sections if s["name"] == "__objc_methname")
mn_bytes = m.data[MN["offset"]:MN["offset"] + MN["size"]]
sel_addr = {}
for name in (b"deviceIRKData", b"deviceIRKData:type:source:completionHandler:",
             b"edPKData", b"identitiesOfType:error:", b"identitiesOfType",
             b"addOrUpdateAdHocPairedIdentity:",
             b"addOrUpdateAdHocPairedIdentity:error:"):
    p = mn_bytes.find(name + b"\x00")
    if p >= 0:
        sel_addr[name] = MN["addr"] + p
log("== selector addresses ==")
for k, v in sel_addr.items():
    log("   %-50r %#x" % (k, v))

# ---- 2. scan __objc_stubs for adrp+add materialising those selectors ----
ST = next(s for s in m.sections if s["name"] == "__objc_stubs")
log("\n== objc stubs matching those selectors ==")
stub_of = {}
va = ST["addr"]
end = ST["addr"] + ST["size"]
while va < end:
    o = m.vm_to_off(va)
    g = list(md.disasm(m.data[o:o + 16], va, count=4))
    regs = {}
    tgt = None
    for i in g:
        toks = [t.strip() for t in i.op_str.split(",")]
        if i.mnemonic == "adrp" and len(toks) > 1 and toks[1].startswith("#"):
            regs[toks[0]] = int(toks[1].lstrip("#"), 16)
        elif i.mnemonic == "add" and len(toks) > 2 and toks[2].startswith("#") \
                and toks[0] in regs and toks[1] in regs:
            tgt = regs[toks[1]] + int(toks[2].lstrip("#"), 16)
    if tgt in sel_addr:
        nm = sel_addr[tgt]
        key = [k for k, v in sel_addr.items() if v == tgt][0]
        stub_of.setdefault(key, va)
        log("   stub %#x  -> %r" % (va, key))
    va += 16

# ---- 3. all bl callers of those stubs in __text ----
TEXT = next(s for s in m.sections if s["seg"] == "__TEXT"
            and s["name"] == "__text")
T0, T1 = TEXT["addr"], TEXT["addr"] + TEXT["size"]
log("\n== bl callers of those stubs ==")
callers = {}
va = T0
while va < T1:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    w = struct.unpack_from("<I", m.data, o)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000:
            imm -= 0x4000000
        t = va + imm * 4
        for key, sva in stub_of.items():
            if t == sva:
                callers.setdefault(key, []).append(va)
    va += 4
for key, lst in callers.items():
    log("   %r : %d callers" % (key, len(lst)))
    for c in lst:
        log("       %#x" % c)

# ---- 4. the 5 FLAGS_UNUSED sites, full context ----
SITES = [0x100117AD8, 0x10012909C, 0x1001291A0, 0x10012D7C4, 0x10014A464]
log("\n== FLAGS_UNUSED subs sites in context ==")
for s in SITES:
    log("\n---- site %#x ----" % s)
    for ln in dis(s - 0x40, 40):
        log(ln)

# ---- 5. resolve the mystery stub called from the priority VAs ----
log("\n== resolve 0x1001b8200 (called at 0x1000e03e0 / 0x1000e0a04) ==")
for ln in dis(0x1001B8200, 6):
    log(ln)
log("   section=%s sym=%s stub=%s" % (m.section_of(0x1001B8200),
                                      m.symbol_at(0x1001B8200),
                                      m.stub_name(0x1001B8200)))
log("   methname nearby: %r" % m.read(0x1001B8200, 8))

# dump the enclosing function of 0x1000e03e0 (walk back to pacibsp)
log("\n== function containing 0x1000e03e0 (walk back for prologue) ==")
va = 0x1000E03E0
start = None
for _ in range(4000):
    o = m.vm_to_off(va)
    if o is None:
        break
    w = struct.unpack_from("<I", m.data, o)[0]
    if w in (0xD503233F, 0xD503237F):   # pacibsp / pacibsp variant
        start = va
        break
    va -= 4
log("   prologue candidate = %s" % (hex(start) if start else None))
if start:
    for ln in dis(start, 90):
        log(ln)

log("\ndone")
