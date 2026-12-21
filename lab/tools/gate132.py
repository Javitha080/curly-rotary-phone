"""gate132 -- resolve worker call-site table targets + window them.

gate131: continuation funnel 0x8c0c -> helper 0x1002868ac (var-stack setup),
which blraa div 0xf7ed (idx = byte+0x7ca) into the real worker region
(0x1002869e0, sub sp #0x1f0). Worker reads args[8] = session+0x8 inner obj,
calls decode-op div 0x3768 (idx = byte+0x720) with (buf,len,&out,&outlen),
then consumes out via div 0xb02 (idx = byte+0x6de) -> expected 0x1001a8090.

Sections:
  [A] enumerate table slots for each idx range -> target histogram
      (OLLVM keeps call targets constant across the 256-byte state range)
  [B] window 0x1001a8090 +/-0x180 (out consumer)
  [C] window decode-op target +/-0x180 (the blob/KP parser?)
  [D] worker bounds from 0x1002869e0 + bl/indirect inventory

Evidence: lab/logs/gate132-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys
from collections import Counter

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
TABLE = 0x1003E3FB0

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


def slot_target(idx: int) -> int | None:
    va = TABLE + idx * 8
    fo = m.vm_to_off(va)
    if fo is None:
        return None
    q = struct.unpack_from("<Q", data, fo)[0]
    tgt = q & 0xFFFFFFFF
    if tgt == 0:
        return None
    return 0x100000000 + tgt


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


# --- [A] idx ranges ----------------------------------------------------------
RANGES = [
    ("0xf7ed helper->worker", 0x7CA, 0x8CA),
    ("0x3768 decode-op", 0x720, 0x820),
    ("0xb02 out-consumer", 0x6DE, 0x7DE),
]
L.append("[A] table target histograms per idx range:")
for label, a, b in RANGES:
    c: Counter = Counter()
    for idx in range(a, b + 1):
        t = slot_target(idx)
        c[t] += 1
    L.append("  %s (idx %s..%s):" % (label, hex(a), hex(b)))
    for t, n in c.most_common(6):
        L.append("    %s x%-3d %s" % (hex(t) if t else "?", n,
                                     name_at(t) if t else ""))


def window(va: int, span: int, label: str) -> list[str]:
    out = ["[%s] %s:" % (label, hex(va))]
    adrp: dict[str, int] = {}
    for ins in disasm_list(va - span, va + span):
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
                                         " OBJ" if base not in ("sp", "x29")
                                         else "")
        elif ins.mnemonic in ("str", "stp", "stur", "strb", "strh") \
                and "[" in ins.op_str:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q.strip() for q in inner.split(",")]
            base = parts[0]
            imm = parts[1] if len(parts) >= 2 else ""
            note = "  ; STORE [%s%s]%s" % (base, imm,
                                          " OBJ" if base not in ("sp", "x29")
                                          else "")
        elif ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                nm = fixups_got.get(t) or name_at(t)
                note = "  ; -> %s %s" % (hex(t), nm)
            except ValueError:
                pass
        elif ins.mnemonic in ("blr", "braa", "blraa", "br"):
            note = "  ; IND"
        mark = " <== HERE" if ins.address == va else ""
        out.append("    %s: %s %s%s%s" % (hex(ins.address), ins.mnemonic,
                                          ins.op_str, note, mark))
    out.append("")
    return out


# --- [B] out consumer --------------------------------------------------------
L += window(0x1001A8090, 0x180, "B out-consumer 0x1001a8090")

# --- [C] decode-op target (filled after [A]; use majority) -------------------
dec_targets = Counter()
for idx in range(0x720, 0x821):
    t = slot_target(idx)
    if t:
        dec_targets[t] += 1
if dec_targets:
    dt = dec_targets.most_common(1)[0][0]
    L += window(dt, 0x180, "C decode-op majority target %s" % hex(dt))

# --- [D] worker bounds -------------------------------------------------------
L.append("[D] worker bounds from 0x1002869e0:")
start = None
for k in range(0, 4000):
    va = 0x1002869E0 - 4 * k
    o = m.vm_to_off(va)
    if o is None:
        continue
    ins = next(iter(md.disasm(data[o:o + 4], va)), None)
    if ins and ins.mnemonic == "pacibsp":
        start = va
        break
L.append("   start: %s" % (hex(start) if start else "?"))
end = None
if start:
    for k in range(1, 40000):
        va = start + 4 * k
        o = m.vm_to_off(va)
        if o is None:
            continue
        ins = next(iter(md.disasm(data[o:o + 4], va)), None)
        if ins and ins.mnemonic == "pacibsp":
            end = va
            break
L.append("   next pacibsp: %s size=%s" % (
    hex(end) if end else "?", hex(end - start) if (end and start) else "?"))
if start and end:
    nb = 0
    nind = 0
    bls: dict[int, int] = {}
    for ins in disasm_list(start, end):
        if ins.mnemonic == "bl":
            nb += 1
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                bls[t] = bls.get(t, 0) + 1
            except ValueError:
                pass
        elif ins.mnemonic in ("blr", "braa", "blraa", "br"):
            nind += 1
    L.append("   bls=%d indirect=%d" % (nb, nind))
    for t, n in sorted(bls.items()):
        L.append("     %s x%d %s" % (hex(t), n,
                                    fixups_got.get(t) or name_at(t)))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate132-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
