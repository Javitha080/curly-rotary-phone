"""gate131 -- decode the shared ingest/validate worker at 0x1002868ac.

gate130: BOTH continuations (ingest 0x1001efcc4 / validate 0x1001efe74)
funnel via blraa div 0x8c0c (single slot) into 0x1002868ac with an args
frame {session+0x10, session+0x18, session+0x8 inner ptr, flag dwords}.
Island has no crypto constants; mega-fn has no bls -- but 0x1002868ac is a
DIFFERENT region never bl-scanned. If verify does imported crypto, it is
here.

Sections:
  [A] __auth_stubs range + stub inventory near worker (raw BL scan
      0x100280000..0x100298000 for targets in __auth_stubs / dylib stubs)
  [B] annotated window 0x1002868ac..0x1002870ac (bl -> names via got_binds)
  [C] enclosing-fn walk back from 0x1002868ac (pacibsp) + extent forward
      (next pacibsp) -> full worker bounds, count bls/blraa in bounds

Evidence: lab/logs/gate131-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import fixups  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []
fixups_got = dict(fixups.got_binds())

syms = []
p = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm"
    r"\syms-mad-24B156.txt")
for line in p.read_text(encoding="utf-8", errors="replace").splitlines():
    if "  " in line:
        a, n = line.split("  ", 1)
        try:
            syms.append((int(a, 16), n))
        except ValueError:
            pass
syms.sort()


def name_at(va: int) -> str:
    best = ("", 0)
    for d, n in syms:
        if d <= va and n:
            best = (n, d)
        elif d > va:
            break
    if best[0]:
        return "%s+%s" % (best[0], hex(va - best[1])) if va != best[1] else best[0]
    return "?"


def stub_got(tva: int) -> str | None:
    try:
        regs: dict[str, int] = {}
        for k in range(4):
            o = m.vm_to_off(tva + 4 * k)
            if o is None:
                return None
            ins = next(iter(md.disasm(data[o:o + 4], tva + 4 * k)), None)
            if ins is None:
                return None
            ops = [x.strip() for x in ins.op_str.split(",")]
            if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                    and ops[0] in regs and ops[1] in regs:
                regs[ops[0]] = regs[ops[1]] + int(ops[2][1:], 16)
            elif ins.mnemonic == "ldr" and "[" in ins.op_str:
                base = ins.op_str.split("[")[1].split(",")[0].strip().rstrip("]")
                if base in regs:
                    g = regs[base]
                    if "#0x" in ins.op_str:
                        g += int(ins.op_str.split("#")[1].split("]")[0], 16)
                    nm = fixups_got.get(g)
                    if nm:
                        return nm
        return None
    except Exception:  # noqa: BLE001
        return None


def disasm_list(va0: int, va1: int) -> list:
    out = []
    cur = va0
    while cur < va1:
        o = m.vm_to_off(cur)
        if o is None:
            cur += 4
            continue
        take = min(0x8000, va1 - cur, len(data) - o)
        got = list(md.disasm(data[o:o + take], cur))
        if not got:
            cur += 4
            continue
        out.extend(got)
        cur = got[-1].address + got[-1].size
    return out


# --- [A] stub ranges ---------------------------------------------------------
L.append("[A] segments:")
for seg in m.segments:
    nm = seg.get("name") or ""
    if "stub" in nm or nm in ("__TEXT_EXEC", "__TEXT"):
        L.append("   %s vm=%s size=%s" % (
            nm, hex(seg["vmaddr"]), hex(seg.get("vmsize") or 0)))

stub_ranges = [(seg["vmaddr"], seg["vmaddr"] + (seg.get("vmsize") or 0))
               for seg in m.segments
               if "stub" in (seg.get("name") or "")]

L.append("")
L.append("[A2] raw BL scan 0x100280000..0x100298000 -> stub/local targets:")
hits = 0
va0 = 0x100280000
o0 = m.vm_to_off(va0)
blob = data[o0:o0 + 0x18000]
for off in range(0, len(blob) - 3, 4):
    w = struct.unpack_from("<I", blob, off)[0]
    if (w & 0xFC000000) != 0x94000000:
        continue
    imm = w & 0x03FFFFFF
    if imm & 0x02000000:
        imm -= 0x04000000
    site = va0 + off
    tgt = site + imm * 4
    in_stub = any(a <= tgt < b for a, b in stub_ranges)
    nm = None
    if in_stub:
        nm = stub_got(tgt) or fixups_got.get(tgt)
    if in_stub or (0x10034E000 <= tgt <= 0x100353000):
        L.append("   %s -> %s %s | %s" % (
            hex(site), hex(tgt), nm or "?", name_at(site)))
        hits += 1
L.append("   stub-range hits: %d" % hits)

# --- [B] window --------------------------------------------------------------
L.append("")
L.append("[B] window 0x1002868ac..0x1002870ac:")
adrp: dict[str, int] = {}
for ins in disasm_list(0x1002868AC, 0x1002870AC):
    ops = [x.strip() for x in ins.op_str.split(",")]
    note = ""
    if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
        adrp[ops[0]] = int(ops[1][1:], 16)
    elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
            and ops[0] in adrp and ops[1] in adrp:
        adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
    elif ins.mnemonic in ("ldr", "ldp", "ldrb", "ldrh") and "[" in ins.op_str:
        inner = ins.op_str.split("[")[1].split("]")[0]
        parts = [q.strip() for q in inner.split(",")]
        base = parts[0]
        imm = parts[1] if len(parts) >= 2 else ""
        note = "  ; LOAD [%s%s]%s" % (base, imm,
                                     " OBJ" if base not in ("sp", "x29") else "")
    elif ins.mnemonic in ("str", "stp", "stur", "strb", "strh") \
            and "[" in ins.op_str:
        inner = ins.op_str.split("[")[1].split("]")[0]
        parts = [q.strip() for q in inner.split(",")]
        base = parts[0]
        imm = parts[1] if len(parts) >= 2 else ""
        note = "  ; STORE [%s%s]%s" % (base, imm,
                                      " OBJ" if base not in ("sp", "x29") else "")
    elif ins.mnemonic == "bl":
        try:
            t = int(ins.op_str.lstrip("#"), 16)
            nm = fixups_got.get(t) or name_at(t)
            note = "  ; -> %s %s" % (hex(t), nm)
        except ValueError:
            pass
    elif ins.mnemonic in ("blr", "braa", "blraa", "br"):
        note = "  ; IND"
    L.append("    %s: %s %s%s" % (hex(ins.address), ins.mnemonic,
                                  ins.op_str, note))

# --- [C] bounds --------------------------------------------------------------
L.append("")
L.append("[C] worker bounds:")
# walk back to pacibsp
cur = 0x1002868AC
start = None
for k in range(1, 4000):
    va = cur - 4 * k
    o = m.vm_to_off(va)
    if o is None:
        continue
    ins = next(iter(md.disasm(data[o:o + 4], va)), None)
    if ins and ins.mnemonic == "pacibsp":
        start = va
        break
L.append("   start pacibsp: %s" % (hex(start) if start else "?"))
# walk forward to next pacibsp
end = None
if start:
    for k in range(1, 20000):
        va = start + 4 * k
        o = m.vm_to_off(va)
        if o is None:
            continue
        ins = next(iter(md.disasm(data[o:o + 4], va)), None)
        if ins and ins.mnemonic == "pacibsp":
            end = va
            break
L.append("   next pacibsp: %s  (size %s)" % (
    hex(end) if end else "?",
    hex(end - start) if (end and start) else "?"))
if start and end:
    nb = 0
    nind = 0
    bl_targets: dict[int, int] = {}
    for ins in disasm_list(start, end):
        if ins.mnemonic == "bl":
            nb += 1
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                bl_targets[t] = bl_targets.get(t, 0) + 1
            except ValueError:
                pass
        elif ins.mnemonic in ("blr", "braa", "blraa", "br"):
            nind += 1
    L.append("   bls=%d indirect=%d" % (nb, nind))
    for t, n in sorted(bl_targets.items()):
        nm = fixups_got.get(t) or name_at(t)
        L.append("     %s x%d  %s" % (hex(t), n, nm))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate131-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
