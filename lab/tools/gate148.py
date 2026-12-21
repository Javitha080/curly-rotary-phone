"""gate148 -- keygen continuation 0x1002a690c + block _2 sign site.

Q: does the session-key object (session+8) come from SecKeyCreateRandomKey
   (=> device/SEP-held => H2 closed) or raw random bytes?
   keygen trampoline eor #0x72 idx +0x718 -> continuation 0x1002a690c
   (gate144 table decode).

Sections:
  [A] window continuation 0x1002a690c head 0x120 + all BLs in
      0x1002a6800..0x1002a7400 (fn range guess) with import names
  [B] window block _2 sign site 0x10032ba00..0x10032ba90 (qSCskg args
      + where the output lands -> signActRequest field?)
  [C] resolve stub 0x10034f07c (session+0x10 setter)
  [D] worker key-madd window 0x100286d50..0x100286e10 (frame slot ->
      is it the session object?)

Evidence: lab/logs/gate148-out.txt
"""
from __future__ import annotations

import pathlib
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


def disasm_list(va0: int, va1: int) -> list:
    out = []
    cur = va0
    while cur < va1:
        oo = m.vm_to_off(cur)
        if oo is None:
            cur += 4
            continue
        take = min(0x8000, va1 - cur, len(data) - oo)
        got = list(md.disasm(data[oo:oo + take], cur))
        if not got:
            cur += 4
            continue
        out.extend(got)
        cur = got[-1].address + got[-1].size
    return out


def annotate(ins, adrp: dict) -> str:
    ops = [x.strip() for x in ins.op_str.split(",")]
    note = ""
    if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
        adrp[ops[0]] = int(ops[1][1:], 16)
    elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
            and ops[0] in adrp and ops[1] in adrp:
        t = adrp[ops[1]] + int(ops[2][1:], 16)
        adrp[ops[0]] = t
        note = "  ; -> %s" % hex(t)
    elif ins.mnemonic == "bl":
        try:
            t = int(ins.op_str.lstrip("#"), 16)
            note = "  ; -> %s %s" % (hex(t), fixups_got.get(t) or name_at(t))
        except ValueError:
            pass
    elif ins.mnemonic in ("blr", "braa", "blraa", "br"):
        note = "  ; IND"
    return note


def window(va0: int, va1: int, title: str, marks: tuple = ()) -> None:
    L.append("")
    L.append(title)
    adrp: dict = {}
    for ins in disasm_list(va0, va1):
        if ins.address >= va1:
            break
        mark = " <== MARK" if ins.address in marks else ""
        L.append("    %s: %s %s%s%s" % (
            hex(ins.address), ins.mnemonic, ins.op_str,
            annotate(ins, adrp), mark))


# --- [A] keygen continuation 0x1002a690c ------------------------------------
window(0x1002A690C, 0x1002A6A2C,
       "[A1] keygen continuation 0x1002a690c head 0x120:")

L.append("")
L.append("[A2] BLs in 0x1002a6400..0x1002a7400 (keygen continuation region):")
va0 = 0x1002A6400
oo0 = m.vm_to_off(va0)
blob = data[oo0:oo0 + 0x1000]
for ins in md.disasm(blob, va0):
    if ins.mnemonic == "bl":
        try:
            t = int(ins.op_str.lstrip("#"), 16)
        except ValueError:
            continue
        L.append("    %s -> %s %s" % (
            hex(ins.address), hex(t), fixups_got.get(t) or name_at(t)))
    elif ins.mnemonic in ("blraa", "blr", "braa"):
        L.append("    %s IND %s" % (hex(ins.address), ins.op_str))

# --- [B] block _2 sign site -------------------------------------------------
window(0x10032BA00, 0x10032BA90,
       "[B] block _2 sign site 0x10032ba00..0x10032ba90 "
       "(qSCskg @0x10032ba38):", marks=(0x10032BA38,))

# --- [C] resolve stub 0x10034f07c -------------------------------------------
L.append("")
L.append("[C] stub 0x10034f07c (session+0x10 setter):")
for ins in disasm_list(0x10034F07C, 0x10034F090):
    L.append("    %s: %s %s" % (hex(ins.address), ins.mnemonic, ins.op_str))
adrp = {}
slot = None
for ins in disasm_list(0x10034F07C, 0x10034F090):
    ops = [x.strip() for x in ins.op_str.split(",")]
    if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
        adrp[ops[0]] = int(ops[1][1:], 16)
    elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
            and ops[0] in adrp and ops[1] in adrp:
        adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
    elif ins.mnemonic == "ldr" and "[" in ins.op_str:
        inner = ins.op_str.split("[")[1].split("]")[0]
        parts = [q.strip() for q in inner.split(",")]
        if parts[0] in adrp:
            off = int(parts[1].lstrip("#"), 0) if len(parts) >= 2 and \
                parts[1].startswith("#") else 0
            slot = adrp[parts[0]] + off
if slot:
    L.append("   slot %s -> %s" % (hex(slot), fixups_got.get(slot)))

# --- [D] worker key-madd window ---------------------------------------------
window(0x100286D50, 0x100286E10,
       "[D] worker key-madd window 0x100286d50..0x100286e10 "
       "(sign args):", marks=(0x100286D88, 0x100286DEC))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate148-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
