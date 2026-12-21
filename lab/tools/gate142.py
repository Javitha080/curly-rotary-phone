"""gate142 -- signing-key origin: keygen 0x100340ea8 + worker sign args.

H1/H2 decisive static question: is the ARS signing key
  (a) device-generated random (SecKeyCreateRandomKey / cccurve25519 / aks)
      -> H2, unfakeable, Track A closes
  (b) derived from handshake secret (serverKP / HKDF / HMAC)
      -> H1, we hold the secret, ARS forgeable

Sections:
  [A] window keygen 0x100340ea8..0x1003411c8 -- imports called:
      SecKeyCreateRandomKey? cccurve25519? cchkdf? aks_*? HKDF?
  [B] window worker sign-site 0x100286d00..0x100286e30, mark the
      madd/ldr at 0x100286dec..0x100286df4 -- show key/data/len/out args
      and trace where x8 (inner obj) is loaded from (frame? session?)
  [C] window block _2 signActRequest producer around 0x10032bd8c
      (0x10032bd00..0x10032be40) -- which sign fn, which key, which data
  [D] generateSession keygen call site context 0x100340ea8 caller window
      0x100328d08..0x100328e00 -- confirm key material -> session+8

Evidence: lab/logs/gate142-out.txt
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


# --- [A] keygen -------------------------------------------------------------
window(0x100340EA8, 0x1003411C8,
       "[A] keygen fn 0x100340ea8..0x1003411c8:",
       marks=(0x100340EA8,))

# --- [B] worker sign site ---------------------------------------------------
window(0x100286D00, 0x100286E30,
       "[B] worker sign-site 0x100286d00..0x100286e30:",
       marks=(0x100286D40, 0x100286D44, 0x100286DEC, 0x100286DF4))

# --- [C] block _2 signActRequest producer -----------------------------------
window(0x10032BD00, 0x10032BE40,
       "[C] block _2 signActRequest context 0x10032bd00..0x10032be40:",
       marks=(0x10032BD8C,))

# --- [D] generateSession keygen call site -----------------------------------
window(0x100328D08, 0x100328E00,
       "[D] generateSession 0x100328d08..0x100328e00:",
       marks=(0x100328D74,))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate142-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
