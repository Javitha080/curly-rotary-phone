"""gate149 -- what does _qSCskg sign? block _2 arg provenance + trampoline.

Sections:
  [A] window block _2 head 0x10032b9b8..0x10032ba08 -- where x20 (session)
      and x21 (data) come from (pre-window for the sign call at 0x10032ba38)
  [B] _qSCskg trampoline 0x100340fd4..0x100341040 -- decode its dispatch
      (eor #0x11 idx +0x70b tables 0x1003a3880/0x1003a3980? verify) and
      resolve the table slot(s) it can reach
  [C] resolve table slots for the decoded idx range 0x70b..0x80a (byte
      xored #0x11) -- list all valid targets with names
  [D] window first 0x100 of each distinct target that looks like a sign
      primitive (imports SecKey*/cc*/CFData*) -- find the 16B producer

Evidence: lab/logs/gate149-out.txt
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


def slot_target(idx: int) -> int | None:
    o = m.vm_to_off(TABLE + idx * 8)
    if o is None:
        return None
    q = struct.unpack_from("<Q", data, o)[0]
    if q == 0:
        return None
    low = q & 0xFFFFFFFF
    if low == 0 or low > 0xFFFFFFFF:
        return None
    div = (q >> 32) & 0xFFFF
    return 0x100000000 | low, div


# --- [A] block _2 head -------------------------------------------------------
window(0x10032B9B8, 0x10032BA08,
       "[A] block _2 head 0x10032b9b8..0x10032ba08 "
       "(x20/x21 provenance):")

# --- [B] _qSCskg trampoline --------------------------------------------------
window(0x100340FD4, 0x100341050,
       "[B] _qSCskg trampoline 0x100340fd4..0x100341050:")

# --- [C] table slots for idx range 0x70b..0x80a -----------------------------
L.append("")
L.append("[C] table slots idx 0x70b..0x80a (targets, div):")
targets: dict[int, list[int]] = {}
for idx in range(0x70B, 0x80B):
    r = slot_target(idx)
    if r is None:
        continue
    tgt, div = r
    targets.setdefault(tgt, []).append(idx)
for tgt in sorted(targets):
    idxs = targets[tgt]
    L.append("    %s div=0x%x idxs=%s | %s" % (
        hex(tgt), 0, idxs[:6], name_at(tgt)))

# --- [D] head of each distinct target (first 0x60) ---------------------------
seen: set[int] = set()
for tgt in sorted(targets):
    if tgt in seen:
        continue
    seen.add(tgt)
    # cheap import sniff: any BL to a known import in first 0x180
    bls = []
    for ins in disasm_list(tgt, tgt + 0x180):
        if ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
            except ValueError:
                continue
            nm = fixups_got.get(t)
            if nm and any(k in nm for k in ("SecKey", "cc", "CFData",
                                            "CCHmac", "CCCrypt", "aks")):
                bls.append(nm)
    if bls:
        L.append("  %s CRYPTO-BLS: %s | %s" % (
            hex(tgt), bls, name_at(tgt)))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate149-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
