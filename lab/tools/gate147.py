"""gate147 -- generateSession tail (session+8/+0x10) + _qSCskg callers.

Q: what stores land at session+8 (key material) and session+0x10?
   generateSession bl list (gate142) has NO SecKeyCreateWithData, so
   session+8 = raw NSData from keygen. Confirm +0x10 setter identity.

Sections:
  [A] window generateSession tail 0x100328df0..0x100328ee0 (after
      initWithBytes:length: at 0x100328df8) - what is stored at +8 / +0x10
  [B] BL callers of _qSCskg 0x100340fd4 (actinfo sign step)
  [C] BL callers of keygen 0x100340ea8 (should be generateSession only)
  [D] resolve stub 0x10034e42c (signingKey's pre-keygen call, w2=0x40000000)

Evidence: lab/logs/gate147-out.txt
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


# --- [A] generateSession tail ------------------------------------------------
window(0x100328DF0, 0x100328EE0,
       "[A] generateSession tail 0x100328df0..0x100328ee0:",
       marks=(0x100328DF8,))

# --- [B] BL callers of _qSCskg ----------------------------------------------
va_all = 0x100000000
o_all = m.vm_to_off(va_all)
blob_all = data[o_all:o_all + 0x3D0000]

for title, tgt in (("[B] BL callers of _qSCskg", 0x100340FD4),
                   ("[C] BL callers of keygen", 0x100340EA8)):
    L.append("")
    L.append("%s %s:" % (title, hex(tgt)))
    hits = []
    for ins in md.disasm(blob_all, va_all):
        if ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
            except ValueError:
                continue
            if t == tgt:
                hits.append(ins.address)
    L.append("   %d callers" % len(hits))
    for h in hits:
        L.append("     %s | %s" % (hex(h), name_at(h)))

# --- [D] resolve stub 0x10034e42c -------------------------------------------
L.append("")
L.append("[D] stub 0x10034e42c raw:")
for ins in disasm_list(0x10034E42C, 0x10034E440):
    L.append("    %s: %s %s" % (hex(ins.address), ins.mnemonic, ins.op_str))
    if ins.mnemonic in ("braa", "br", "b"):
        # compute slot
        break
# compute slot manually: adrp x17,page; add x17,#off; ldr x16,[x17]
adrp = {}
slot = None
for ins in disasm_list(0x10034E42C, 0x10034E440):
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
    o = m.vm_to_off(slot)
    if o is not None:
        L.append("   raw qword %s" % hex(struct.unpack_from("<Q", data, o)[0]))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate147-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
