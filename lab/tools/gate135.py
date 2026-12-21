"""gate135 -- ARS source resolution: xrefs + sign-helper reachability + commands.

Findings so far: verify chain has NO crypto (byte-compare model); sign helper
0x1001a7ac8 (SecKeyCreateSignature) IS a table target (slot 0x1003e7f08,
idx 0x7eb); kMA constants kMASessionSignatureKey='X-Apple-Signature'
(0x1003d1bd0) / kMASessionSignaturePublicKey='X-Apple-Sig-Key' (0x1003d1bc8);
dispatcher command strings near 0x1003d1558.

Sections:
  [A] xrefs (adrp+add/ldr patterns) to 0x1003d1bd0 / 0x1003d1bc8 /
      'signActRequest' string VA / CreateTunnel1ActivationInfoRequest
      command VA 0x1003d1570 -> reader/writer sites with names
  [B] table slot 0x1003e7f08 raw qword -> diversity; scan whole __text for
      `mov x17, #<div>` sites -> who can dispatch to sign helper
  [C] dispatcher command cfstring census: all cfstrings 0x1003d1400..0x1003d1800
      (command-name neighborhood)
  [D] window 0x10032b7c0..0x10032b980 (createTunnel1 block .202 echo area,
      kMAServerSessionKey xref 0x10032b8d4) -> see if signature keys read here

Evidence: lab/logs/gate135-out.txt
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


# locate 'signActRequest' cstring VA (find in __cstring via bytes)
sigact_va = None
for seg in m.segments:
    nm = seg.get("name") or ""
    if nm not in ("__TEXT", "__cstring", "__const"):
        continue
    o0 = seg.get("fileoff") or 0
    fsz = seg.get("filesize") or 0
    va0 = seg["vmaddr"]
    blob = data[o0:o0 + fsz]
    i = blob.find(b"signActRequest\x00")
    if i >= 0:
        sigact_va = va0 + i
        break
L.append("[A] string VAs: signActRequest=%s" % (
    hex(sigact_va) if sigact_va else "?"))

TARGETS = {
    "X-Apple-Signature(kMASessionSignatureKey)": 0x1003D1BD0,
    "X-Apple-Sig-Key(kMASessionSignaturePublicKey)": 0x1003D1BC8,
    "signActRequest": sigact_va,
    "CreateTunnel1ActivationInfoRequest": 0x1003D1570,
    "CreateActivationInfoRequest": 0x1003D1558,
}
# cfstring struct: {isa,flags,ptr,len} -> chars at ptr; xrefs load the STRUCT va
# scan adrp+add / adrp+ldr producing each struct VA
L.append("[A2] xref scan (adrp+add -> struct VA; adrp+ldr #imm -> struct VA):")
va0 = 0x100000000
o_all = m.vm_to_off(va0)
blob_all = data[o_all:o_all + 0x3D0000]
adrp: dict[str, int] = {}
# one pass, track adrp regs, on add/ldr check target
ins_iter = md.disasm(blob_all, va0)
want = {v for v in TARGETS.values() if v}
sites: dict[int, list[int]] = {v: [] for v in want}
for ins in ins_iter:
    ops = [x.strip() for x in ins.op_str.split(",")]
    if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
        adrp[ops[0]] = int(ops[1][1:], 16)
    elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
            and ops[0] in adrp and ops[1] in adrp:
        t = adrp[ops[1]] + int(ops[2][1:], 16)
        adrp[ops[0]] = t
        if t in want:
            sites[t].append(ins.address)
    elif ins.mnemonic == "ldr" and "[" in ins.op_str and ops[0] in adrp:
        # ldr xN, [xM, #imm]
        inner = ins.op_str.split("[")[1].split("]")[0]
        parts = [q.strip() for q in inner.split(",")]
        if parts[0] in adrp and len(parts) >= 2 and parts[1].startswith("#"):
            t = adrp[parts[0]] + int(parts[1].lstrip("#"), 0)
            if t in want:
                sites[t].append(ins.address)

for tv, va in TARGETS.items():
    if va is None:
        continue
    L.append("   %s (%s): %d xrefs" % (tv, hex(va), len(sites.get(va) or [])))
    for s in (sites.get(va) or [])[:30]:
        L.append("     %s | %s" % (hex(s), name_at(s)))

# --- [B] sign helper slot diversity -----------------------------------------
L.append("")
L.append("[B] sign-helper slot + dispatch sites:")
fo = m.vm_to_off(0x1003E7F08)
q = struct.unpack_from("<Q", data, fo)[0]
div = (q >> 32) & 0xFFFF
tgt = 0x100000000 + (q & 0xFFFFFFFF)
L.append("   slot 0x1003e7f08 q=%016x div=%s tgt=%s | %s" % (
    q, hex(div), hex(tgt), name_at(tgt)))
# scan for mov x17, #div
pat_lo = struct.pack("<I", 0xD2800000 | ((div & 0xFFFF) << 5) | 17)
# movz x17, #imm16 => 0xD2800000 | imm16<<5 | Rd
hits = []
for off in range(0, len(blob_all) - 3, 4):
    w = struct.unpack_from("<I", blob_all, off)[0]
    if w == struct.unpack("<I", pat_lo)[0]:
        hits.append(va0 + off)
L.append("   `movz x17, #%s` sites: %d" % (hex(div), len(hits)))
for s in hits[:40]:
    L.append("     %s | %s" % (hex(s), name_at(s)))

# --- [C] command cfstring census --------------------------------------------
L.append("")
L.append("[C] cfstrings 0x1003d1400..0x1003d1800 (command neighborhood):")
for va in range(0x1003D1400, 0x1003D1800, 8):
    # cfstring_at via fixups
    try:
        r = fixups.cfstring_at(va)
    except Exception:  # noqa: BLE001
        r = None
    if r and isinstance(r, tuple) and len(r) >= 4:
        s = r[3] if isinstance(r[3], str) else None
        if s is None and len(r) >= 2:
            # some impls return (flags, ptr, len) or dict
            pass
    # fallback: read struct manually
    fo2 = m.vm_to_off(va)
    if fo2 is None:
        continue
    isa, fl, ptr, ln = struct.unpack_from("<QQQQ", data, fo2)
    if 0x100000000 <= ptr <= 0x100400000 and 0 < ln < 200:
        po = m.vm_to_off(ptr)
        if po is not None:
            s = data[po:po + ln]
            try:
                txt = s.decode("utf-8")
            except UnicodeDecodeError:
                continue
            if txt.isprintable():
                L.append("   %s len=%d %r" % (hex(va), ln, txt))

# --- [D] block .202 window ---------------------------------------------------
L.append("")
L.append("[D] window 0x10032b7c0..0x10032b980 (createTunnel1 .202):")
adrp2: dict[str, int] = {}
cur = 0x10032B7C0
while cur < 0x10032B980:
    o = m.vm_to_off(cur)
    if o is None:
        cur += 4
        continue
    got = list(md.disasm(data[o:o + 0x800], cur))
    if not got:
        cur += 4
        continue
    for ins in got:
        if ins.address >= 0x10032B980:
            break
        ops = [x.strip() for x in ins.op_str.split(",")]
        note = ""
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp2[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp2 and ops[1] in adrp2:
            t = adrp2[ops[1]] + int(ops[2][1:], 16)
            adrp2[ops[0]] = t
            # cfstring decode attempt
            fo3 = m.vm_to_off(t)
            if fo3 is not None:
                _isa, _fl, ptr, ln = struct.unpack_from("<QQQQ", data, fo3)
                if 0x100000000 <= ptr <= 0x100400000 and 0 < ln < 200:
                    po = m.vm_to_off(ptr)
                    if po is not None:
                        try:
                            txt = data[po:po + ln].decode("utf-8")
                            if txt.isprintable():
                                note = "  ; CFSTR %r" % txt
                        except UnicodeDecodeError:
                            pass
            if not note:
                note = "  ; -> %s" % hex(t)
        elif ins.mnemonic == "bl":
            try:
                t2 = int(ins.op_str.lstrip("#"), 16)
                note = "  ; -> %s %s" % (hex(t2),
                                         fixups_got.get(t2) or name_at(t2))
            except ValueError:
                pass
        elif ins.mnemonic in ("blr", "braa", "blraa", "br"):
            note = "  ; IND"
        L.append("    %s: %s %s%s" % (hex(ins.address), ins.mnemonic,
                                      ins.op_str, note))
    cur = got[-1].address + got[-1].size

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate135-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
