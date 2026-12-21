"""gate128 -- inside-the-FSM verify trace: status producers + field reads.

gate126/127 closed the outer structure:
  - crypto cluster = X509/CMS cert path ONLY (blr key-type switch)
  - dispatch table has ZERO targets in session/crypto regions
  - mega-fn has no bls except stack_chk
=> the ARS verify + -42928 producer lives INSIDE the OLLVM island as pure
   ALU. Question: which OBJECT FIELD does it read (the verify key), and
   where is -42928 decided?

Sections:
  [A] MOVN status producers (0xa7af/-42928, 0xa794/-42901, 0xa426/-42023)
      in 0x1001ef000..0x10020c000 -> VA list
  [B] window +/-0x70 around each -42928 site (cmp/csel/ldr context)
  [C] non-stack field READ histogram  [reg,#imm] (imm<=0x180) in FSM+island
      and site-C cluster -> which session/cert offsets the verify consumes
  [D] non-stack field WRITE histogram -> offsets written in same regions

Evidence: lab/logs/gate128-out.txt
"""
from __future__ import annotations

import pathlib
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


REGIONS = [
    ("FSM+island+mega", 0x1001EF000, 0x10020C000),
    ("siteC-cluster", 0x1001A7000, 0x1001B0000),
]

STATUS_IMMS = {0xA7AF: -42928, 0xA794: -42901, 0xA426: -42023,
               0xA7A3: -42916, 0xA793: -42900, 0xA79B: -42940}

READ_KEYS = ("ldr", "ldrb", "ldrh", "ldp", "ldur", "ldtr", "ldursw",
             "ldrsb", "ldrsh", "ldrswh")
WRITE_KEYS = ("str", "strb", "strh", "stp", "stur", "sttr")


def disasm_list(va0: int, va1: int) -> list:
    """Simple stepping disasm (skipdata=True yields .byte insns too)."""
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


def parse_mem(op_str: str):
    """Return (base_reg, imm) if op_str has [reg, #imm] else None."""
    if "[" not in op_str:
        return None
    inner = op_str.split("[", 1)[1].split("]", 1)[0]
    parts = [x.strip() for x in inner.split(",")]
    base = parts[0]
    imm = 0
    if len(parts) >= 2:
        t = parts[1].lstrip("#")
        try:
            imm = int(t, 0)
        except ValueError:
            return None
    return base, imm


# --- collect per-region ------------------------------------------------------
region_insns: dict[str, list] = {}
for rname, a, b in REGIONS:
    region_insns[rname] = disasm_list(a, b)

# --- [A] status producers ----------------------------------------------------
L.append("[A] MOVN status producers:")
for rname, a, b in REGIONS:
    for ins in region_insns[rname]:
        if ins.mnemonic != "movn":
            continue
        ops = [x.strip() for x in ins.op_str.split(",")]
        if len(ops) < 2 or not ops[1].startswith("#"):
            continue
        try:
            imm = int(ops[1][1:], 16) if ops[1].startswith("#0x") \
                else int(ops[1][1:])
        except ValueError:
            continue
        if imm in STATUS_IMMS:
            L.append("   %s %s  = %d  | %s" % (
                hex(ins.address), ins.mnemonic, STATUS_IMMS[imm],
                name_at(ins.address)))

# --- [B] windows around -42928 ---------------------------------------------
L.append("")
L.append("[B] window around -42928 producers (+/-0x70):")


def window(va: int, span: int, label: str) -> list[str]:
    out = ["[%s] %s:" % (label, hex(va))]
    adrp: dict[str, int] = {}
    start = va - span
    end = va + span
    for ins in disasm_list(start, end):
        ops = [x.strip() for x in ins.op_str.split(",")]
        note = ""
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
        elif ins.mnemonic in READ_KEYS + WRITE_KEYS:
            pm = parse_mem(ins.op_str)
            if pm:
                base, imm = pm
                note = "  ; [%s,#%s]" % (base, hex(imm))
                if base not in ("sp", "x29"):
                    note += " HEAP/OBJ"
                if ins.mnemonic in WRITE_KEYS:
                    note += " STORE"
        elif ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                nm = fixups_got.get(t)
                note = "  ; -> %s %s" % (hex(t), nm or name_at(t))
            except ValueError:
                pass
        elif ins.mnemonic in ("cmp", "subs", "sub", "csel", "cset", "ccmp"):
            note = "  ; CMP"
        mark = " <== -42928" if ins.address == va else ""
        out.append("    %s: %s %s%s%s" % (
            hex(ins.address), ins.mnemonic, ins.op_str, note, mark))
    out.append("")
    return out


n_win = 0
for rname, a, b in REGIONS:
    for ins in region_insns[rname]:
        if ins.mnemonic != "movn":
            continue
        ops = [x.strip() for x in ins.op_str.split(",")]
        if len(ops) < 2 or not ops[1].startswith("#0x"):
            continue
        imm = int(ops[1][1:], 16)
        if STATUS_IMMS.get(imm) == -42928 and n_win < 8:
            L += window(ins.address, 0x70, "%s producer" % rname)
            n_win += 1

# --- [C]/[D] field read/write histograms -----------------------------------
L.append("[C] non-stack field READ histogram (imm<=0x180):")
for rname, a, b in REGIONS:
    rc: Counter = Counter()
    wc: Counter = Counter()
    samples: dict[int, list[str]] = {}
    for ins in region_insns[rname]:
        if ins.mnemonic in READ_KEYS:
            pm = parse_mem(ins.op_str)
            if pm and pm[0] not in ("sp", "x29") and 0 <= pm[1] <= 0x180:
                rc[pm[1]] += 1
                samples.setdefault(pm[1], []).append(
                    "%s %s %s" % (hex(ins.address), ins.mnemonic, ins.op_str))
        elif ins.mnemonic in WRITE_KEYS:
            pm = parse_mem(ins.op_str)
            if pm and pm[0] not in ("sp", "x29") and 0 <= pm[1] <= 0x180:
                wc[pm[1]] += 1
    L.append("  %s reads:" % rname)
    for imm, n in sorted(rc.items()):
        L.append("    +%s : %d   e.g. %s" % (
            hex(imm), n, samples[imm][0]))
    L.append("  %s writes:" % rname)
    for imm, n in sorted(wc.items()):
        L.append("    +%s : %d" % (hex(imm), n))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate128-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
