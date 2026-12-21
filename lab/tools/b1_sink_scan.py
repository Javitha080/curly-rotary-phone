"""B1 THE SINK -- scan rapportd 24B156 __TEXT,__text for length-arithmetic that
is NOT bounds-checked, per the 27.3 fix (IRK==0x10, EdPK==0x20).

A) every `subs wN,wN,#0x10` / `#0x20` (and x-form), classified:
     FLAGS_CONSUMED  -> next insn is a conditional branch (a bounds check)
     FLAGS_UNUSED    -> CANDIDATE (result used as a value, not tested)
B) for each CANDIDATE: forward-trace the destination register to the first
     call that takes it as an argument (x0..x7) -> the consuming call.
C) locate deviceIRKData / edPKData / identitiesOfType strings + code xrefs.
D) RPPairing* method names from __objc_methname.

Evidence: lab/logs/b1_sink_scan.txt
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
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\b1_sink_scan.txt")
lines = []


def log(s=""):
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8", errors="replace")


TEXT = next(s for s in m.sections if s["seg"] == "__TEXT"
            and s["name"] == "__text")
T0, T1 = TEXT["addr"], TEXT["addr"] + TEXT["size"]
log("__text = %#x .. %#x  (%#x bytes)" % (T0, T1, T1 - T0))

# ---- decode whole __text once ----
insns = {}          # addr -> (mnemonic, op_str)
order = []
va = T0
while va < T1:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    got = list(md.disasm(m.data[o:o + 4], va, count=1))
    if not got:
        va += 4
        continue
    i = got[0]
    insns[va] = (i.mnemonic, i.op_str)
    order.append(va)
    va += 4
log("decoded %d insns" % len(order))
idx_of = {a: n for n, a in enumerate(order)}

# ---- A: find SUBS immediate 0x10 / 0x20 ----
COND_BR = {"b.lo", "b.ls", "b.cc", "b.hs", "b.hi", "b.lt", "b.le",
           "b.gt", "b.ge", "b.eq", "b.ne", "b.mi", "b.pl", "b.vs", "b.vc"}
# arg registers as written by capstone
ARGREGS = {"x%d" % k for k in range(8)} | {"w%d" % k for k in range(8)}

cands = []
checked = []
for a in order:
    o = m.vm_to_off(a)
    w = struct.unpack_from("<I", m.data, o)[0]
    for base, bit64 in ((0x71000000, False), (0xF1000000, True)):
        if (w & 0x7F800000) != base:
            continue
        sh = (w >> 22) & 1
        imm12 = (w >> 10) & 0xFFF
        imm = (imm12 << 12) if sh else imm12
        if imm not in (0x10, 0x20):
            continue
        rn = (w >> 5) & 0x1F
        rd = w & 0x1F
        pre = "x" if bit64 else "w"
        nxt = idx_of.get(a)
        nxt_a = order[nxt + 1] if nxt is not None and nxt + 1 < len(order) else None
        nm, ops = insns.get(nxt_a, ("?", ""))
        consumed = nm in COND_BR
        rec = dict(addr=a, imm=imm, rd=pre + str(rd), rn=pre + str(rn),
                   next_a=nxt_a, next=nm + " " + ops, consumed=consumed)
        (checked if consumed else cands).append(rec)
        break

log("\n== A: SUBS #0x10/#0x20 totals ==")
log("  FLAGS_CONSUMED (bounds-checked): %d" % len(checked))
log("  FLAGS_UNUSED  (candidates)     : %d" % len(cands))

# ---- B: forward trace candidates ----
def resolve(t):
    sec = m.section_of(t)
    if sec in ("__TEXT,__stubs", "__TEXT,__auth_stubs"):
        return m.stub_name(t) or ("stub:%#x" % t)
    return m.symbol_at(t) or ""


WRITE_SKIP = {"cmp", "cmn", "tst", "ccmp", "csinc", "cset", "csel"}


def trace(a, rd, limit=40):
    """Follow rd from just after `a` to the first call taking it as an arg."""
    start = idx_of.get(a)
    if start is None:
        return []
    hits = []
    seen_w = rd.replace("x", "w")
    for k in range(start + 1, min(start + limit, len(order))):
        cur = order[k]
        nm, ops = insns[cur]
        if nm in ("ret", "retab", "brk"):
            break
        if nm == "bl":
            args = [p.strip().split(" ")[-1] for p in ops.split(",")]
            # normalise: last token of each operand
            toks = [p.strip() for p in ops.split(",")]
            if rd in toks or seen_w in toks:
                pos = [i for i, t in enumerate(toks) if t in (rd, seen_w)]
                try:
                    tgt = int(ops.split(",")[-1].strip().lstrip("#"), 16)
                except ValueError:
                    tgt = None
                hits.append(dict(call=cur, tgt=tgt,
                                 name=resolve(tgt) if tgt else "",
                                 argpos=pos))
                if hits:
                    return hits
            # caller-saved clobber if not an arg -> dead
            break
        # overwrite of rd?
        if nm not in WRITE_SKIP and toks_first(ops) in (rd, seen_w):
            break
    return hits


def toks_first(ops):
    return ops.split(",")[0].strip()


log("\n== B: candidate forward traces (first consuming call) ==")
shown = 0
for rec in cands:
    hits = trace(rec["addr"], rec["rd"])
    rec["hits"] = hits
    if not hits:
        continue
    shown += 1
    h = hits[0]
    log("  %#x  subs %s, %s, #%#x   next=%s" % (
        rec["addr"], rec["rd"], rec["rn"], rec["imm"], rec["next"]))
    log("      -> call %#x  %s   argpos=%s" % (
        h["call"], h["name"] or "?", h["argpos"]))
log("  candidates with a consuming call: %d / %d" % (shown, len(cands)))

# dump ALL candidates regardless (compact)
log("\n== B2: full candidate list ==")
for rec in cands:
    h = rec["hits"][0] if rec.get("hits") else None
    log("  %#x  subs %s,%s,#%#x  next=%-22s consume=%s" % (
        rec["addr"], rec["rd"], rec["rn"], rec["imm"], rec["next"],
        ("%#x %s" % (h["call"], h["name"])) if h else "-"))

# ---- C: string locations + xrefs ----
log("\n== C: key strings ==")
NEEDLES = [b"deviceIRKData", b"edPKData", b"identitiesOfType",
           b"DeviceIRK", b"EdPK", b"AdHocPaired", b"adHocPaired",
           b"IRKData", b"bad IRK length", b"Bad DeviceIRK",
           b"Bad EdPK", b"public key length"]
strlocs = {}
for nd in NEEDLES:
    start = 0
    found = []
    while True:
        p = m.data.find(nd, start)
        if p < 0:
            break
        # map file off -> vm
        vm = None
        for s in m.segments:
            if s["fileoff"] <= p < s["fileoff"] + s["filesize"]:
                vm = s["vmaddr"] + (p - s["fileoff"])
                break
        found.append((p, vm))
        start = p + 1
    strlocs[nd] = found
    log("  %-22r -> %s" % (nd, [hex(v) if v else None for _, v in found][:6]))

# xrefs to those string VAs (adrp+add / adrp+ldr materialisation)
log("\n== C2: code xrefs to the string addresses ==")
want = {}
for nd, fl in strlocs.items():
    for p, vm in fl:
        if vm:
            want[vm] = nd.decode("latin1")
va = T0
adrp = {}
while va < T1:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    got = list(md.disasm(m.data[o:o + 4], va, count=1))
    if not got:
        va += 4
        continue
    i = got[0]
    toks = [t.strip() for t in i.op_str.split(",")]
    if i.mnemonic == "adrp" and len(toks) > 1 and toks[1].startswith("#"):
        adrp[toks[0]] = int(toks[1].lstrip("#"), 16)
    elif i.mnemonic == "add" and len(toks) > 2 and toks[2].startswith("#") \
            and toks[0] in adrp and toks[1] in adrp:
        tgt = adrp[toks[1]] + int(toks[2].lstrip("#"), 16)
        if tgt in want:
            log("  %#x  add %s -> %#x  %r" % (va, toks[0], tgt, want[tgt]))
        adrp[toks[0]] = tgt
    elif i.mnemonic in ("ret", "retab", "brk"):
        adrp.clear()
    va += 4

# ---- D: RPPairing / identity method names ----
log("\n== D: objc method names of interest ==")
mo = m.vm_to_off(0x10021BC20)   # __objc_methname
mn = m.data[mo:mo + 0x1EAF0]
for nd in (b"identitiesOfType", b"deviceIRKData", b"edPKData",
           b"addOrUpdateAdHocPairedIdentity", b"identityOfType",
           b"pairingSession", b"RPPairing"):
    start = 0
    while True:
        p = mn.find(nd, start)
        if p < 0:
            break
        s = mn[p:mn.find(b"\x00", p)]
        log("  %#x  %r" % (0x10021BC20 + p, s))
        start = p + 1

log("\ndone")
