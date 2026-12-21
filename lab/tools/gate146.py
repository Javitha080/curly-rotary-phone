"""gate146 -- who creates/holds the verify key? signingKey callers.

H1/H2: the verify worker re-signs via SecKeyCreateSignature with a key
loaded from the frame. If that key = -[MACollectionInterface signingKey]
(lazily SecKeyCreateRandomKey -> device/SEP random) => H2.
If the session's key material is handshake-derived => H1.

Sections:
  [A] locate signingKey fn start (walk back pacibsp from 0x1002e2768)
  [B] all BL callers of signingKey -> name + window head 0x50
  [C] locate signatureForData:error: (0x1002e31b0) callers (known:
      copyIngestHeaders, block.243) - confirm no session/verify path
  [D] does the actinfo/session path call signingKey? window
      createTunnel1ActivationInfo 0x10032aa5c head + block _2 start
      for bl to signingKey / signatureForData

Evidence: lab/logs/gate146-out.txt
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


# --- [A] signingKey fn start ------------------------------------------------
# _SecKeyCreateRandomKey site 0x1002e28dc is signingKey+0x174
probe = 0x1002E28DC - 0x174
fn_start = probe
insns = disasm_list(max(0x100000000, probe - 0x400), probe + 4)
for i, ins in enumerate(insns):
    if ins.address <= probe and ins.mnemonic == "pacibsp":
        fn_start = ins.address
L.append("[A] signingKey fn: probe %s -> start %s | %s" % (
    hex(probe), hex(fn_start), name_at(fn_start)))
# find fn end: next pacibsp after
fn_end = fn_start + 0x400
for ins in disasm_list(fn_start + 4, fn_start + 0x800):
    if ins.mnemonic == "pacibsp":
        fn_end = ins.address
        break
L.append("   fn end ~%s size=0x%x" % (hex(fn_end), fn_end - fn_start))

# --- [B] BL callers of signingKey -------------------------------------------
L.append("")
L.append("[B] BL callers of signingKey %s:" % hex(fn_start))
callers = []
va_all = 0x100000000
o_all = m.vm_to_off(va_all)
blob_all = data[o_all:o_all + 0x3D0000]
for ins in md.disasm(blob_all, va_all):
    if ins.mnemonic == "bl":
        try:
            t = int(ins.op_str.lstrip("#"), 16)
        except ValueError:
            continue
        if t == fn_start:
            callers.append(ins.address)
L.append("   %d callers" % len(callers))
for c in callers:
    L.append("     %s | %s" % (hex(c), name_at(c)))

# --- [C] signatureForData callers -------------------------------------------
sig_fn = 0x1002E31B0
L.append("")
L.append("[C] BL callers of signatureForData:error: %s:" % hex(sig_fn))
scallers = []
for ins in md.disasm(blob_all, va_all):
    if ins.mnemonic == "bl":
        try:
            t = int(ins.op_str.lstrip("#"), 16)
        except ValueError:
            continue
        if t == sig_fn:
            scallers.append(ins.address)
L.append("   %d callers" % len(scallers))
for c in scallers:
    L.append("     %s | %s" % (hex(c), name_at(c)))

# --- [D] window actinfo head + block _2 start for key calls -----------------
window(0x10032AA5C, 0x10032AB40,
       "[D1] createTunnel1ActivationInfo head 0x10032aa5c..0x10032ab40:")
window(0x10032B9B8, 0x10032BA60,
       "[D2] block _2 start 0x10032b9b8..0x10032ba60:")

# --- [E] window signingKey head to see what it stores -----------------------
window(fn_start, fn_start + 0x1C0,
       "[E] signingKey head %s:" % hex(fn_start),
       marks=(0x1002E28DC,))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate146-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
