"""gate137 -- signActRequest production + worker key-source resolution.

ars_capture2 found the actinfo response fields:
  signActRequest (16 B), RKSignature (69 B DER), FairPlaySignature,
  FairPlayCertChain, RKCertification, serverKP, ActivationInfoXML

'signActRequest' cstring @ 0x1003be867 had 0 direct xrefs in gate135
(adrp+add scan) -- but it may be referenced via a CFString struct whose
chars pointer = 0x1003be867. Find that struct, then its code xrefs.

Also resolve the worker's signing key source: gate136 [A] showed
`madd x0, x8, x9, x10` after `ldr x8, [x12, #const]` -- which session
field? Device key (session+0x20, generateSession store) = H2, or
latched serverKP (handshake-derived) = H1?

Sections:
  [A] find CFString struct pointing at 0x1003be867 (scan __cfstring-ish
      qwords for ptr==0x1003be867), then adrp+add xrefs to that struct
  [B] window createTunnel1ActivationInfo 0x10032aa5c..0x10032ae00
      (first 0x3a4 bytes) -- how signActRequest / fields are assembled
  [C] worker key trace: window 0x100286c80..0x100286d50 (before the
      madd) -- find x12 origin and the real field offset
  [D] list ALL session-object stores in generateSession 0x100328d08..+
      (which offsets hold what)

Evidence: lab/logs/gate137-out.txt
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


def annotate(ins, adrp: dict) -> str:
    ops = [x.strip() for x in ins.op_str.split(",")]
    note = ""
    if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
        adrp[ops[0]] = int(ops[1][1:], 16)
    elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
            and ops[0] in adrp and ops[1] in adrp:
        t = adrp[ops[1]] + int(ops[2][1:], 16)
        adrp[ops[0]] = t
        fo = m.vm_to_off(t)
        if fo is not None and fo + 32 <= len(data):
            _isa, _fl, ptr, ln = struct.unpack_from("<QQQQ", data, fo)
            if 0x100000000 <= ptr <= 0x100400000 and 0 < ln < 300:
                po = m.vm_to_off(ptr)
                if po is not None:
                    try:
                        txt = data[po:po + ln].decode("utf-8")
                        if txt.isprintable():
                            return "  ; CFSTR %r" % txt
                    except UnicodeDecodeError:
                        pass
        note = "  ; -> %s" % hex(t)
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


# --- [A] CFString struct for signActRequest --------------------------------
L.append("[A] CFString struct search for 'signActRequest' chars @ 0x1003be867:")
target_chars = 0x1003BE867
struct_hits = []
# scan all loaded qwords in likely cfstring ranges
for seg in m.segments:
    nm = seg.get("name") or ""
    va0 = seg.get("vmaddr") or 0
    fsz = seg.get("filesize") or 0
    o0 = seg.get("fileoff") or 0
    if fsz == 0 or fsz > 0x2000000:
        continue
    blob = data[o0:o0 + fsz]
    for off in range(0, len(blob) - 31, 8):
        isa, fl, ptr, ln = struct.unpack_from("<QQQQ", blob, off)
        if ptr == target_chars and 0 < ln < 100:
            va = va0 + off
            struct_hits.append((va, ln, nm))
L.append("   struct hits: %d" % len(struct_hits))
for va, ln, nm in struct_hits:
    L.append("     %s len=%d seg=%s | %s" % (hex(va), ln, nm, name_at(va)))

# xrefs to those struct VAs
want = {va for va, _, _ in struct_hits}
if want:
    va_all = 0x100000000
    o_all = m.vm_to_off(va_all)
    blob_all = data[o_all:o_all + 0x3D0000]
    adrp: dict = dict()
    sites = {v: [] for v in want}
    for ins in md.disasm(blob_all, va_all):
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
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q.strip() for q in inner.split(",")]
            if parts[0] in adrp and len(parts) >= 2 and parts[1].startswith("#"):
                t = adrp[parts[0]] + int(parts[1].lstrip("#"), 0)
                if t in want:
                    sites[t].append(ins.address)
    for tv in want:
        L.append("   xrefs to %s: %d" % (hex(tv), len(sites[tv])))
        for s in sites[tv][:20]:
            L.append("     %s | %s" % (hex(s), name_at(s)))

# --- [B] createTunnel1ActivationInfo window --------------------------------
window(0x10032AA5C, 0x10032AE00,
       "[B] createTunnel1ActivationInfo 0x10032aa5c..0x10032ae00:")

# --- [C] worker key origin --------------------------------------------------
window(0x100286C40, 0x100286D50,
       "[C] worker key-load context before madd (0x100286d88):",
       marks=(0x100286D88, 0x100286D44))

# --- [D] generateSession stores --------------------------------------------
window(0x100328D08, 0x100328E40,
       "[D] generateSession 0x100328d08..0x100328e40 (session field stores):")

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate137-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
