"""gate126 -- fixup-aware const-pointer + CFString decode + capture dump.

Fixes:
  - manual CFString decoder had wrong field order (fixups: isa,flags,ptr,len)
  - raw qword table scan missed fixup-encoded const pointers in __DATA_CONST
    (rebase/auth slots) -> iter_fixups() decodes them

Sections:
  [A] handshake capture plist keys/sizes (authoritative field names)
  [B] cfstring_at over kMA constant range 0x1003d1700..0x1003d1c00
  [C] find_cfstrings content search (serverKP/Signature/KeyResponse/...)
  [D] iter_fixups -> slots pointing at crypto/session fns (const fptr tables)
  [E] adrp+add materialization scan for the 0-bl crypto fns (blr targets)

Evidence: lab/logs/gate126-out.txt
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


# --- [A] capture dump -------------------------------------------------------
import plistlib  # noqa: E402

L.append("[A] handshake capture:")
hp = pathlib.Path(r"lab\logs\hs-resp-20261214-210530.plist")
d = plistlib.loads(hp.read_bytes())
for k in sorted(d):
    v = d[k]
    if isinstance(v, (bytes, bytearray)):
        L.append("   %-32s bytes[%d] head=%s" % (k, len(v), bytes(v[:8]).hex()))
    elif isinstance(v, dict):
        L.append("   %-32s dict keys=%s" % (k, sorted(v)))
    else:
        L.append("   %-32s %s" % (k, repr(v)[:110]))

# --- [B] kMA CFString range -------------------------------------------------
L.append("")
L.append("[B] cfstring_at 0x1003d1700..0x1003d1c00:")
for va in range(0x1003D1700, 0x1003D1C00, 8):
    s = fixups.cfstring_at(va)
    if s:
        L.append("   %s: %r" % (hex(va), s))

# --- [C] content search -----------------------------------------------------
L.append("")
L.append("[C] find_cfstrings:")
for needle in ("serverKP", "Handshake", "SUInfo", "FDR", "Signature",
               "SessionKey", "KeyResponse", "IngestBody", "OverrideURL",
               "Session", "Activation"):
    hits = fixups.find_cfstrings(needle)
    for va, s in hits[:14]:
        L.append("   %-14s %s: %r" % (needle, hex(va), s))
    if len(hits) > 14:
        L.append("   %-14s ... %d more" % (needle, len(hits) - 14))

# --- [D] const fptr slots ---------------------------------------------------
L.append("")
L.append("[D] fixup slots -> crypto/session fns:")
want = {
    0x100342314: "_validateSignatureEC",
    0x100342038: "_validateSignatureRSA",
    0x100341E34: "_validateSignaturePQCComposite",
    0x100344DDC: "_validateSignerInfo",
    0x100344E6C: "_validateSignerInfoAndChain",
    0x1003436A4: "_CMSParseContentInfoSignedDataWithOptions",
    0x100344F38: "_CMSVerify",
    0x100343968: "_CMSParseSignedData",
    0x100348168: "_X509CertificateParseSPKI",
    0x1003488D4: "_X509CertificateCheckSignatureWithPublicKey",
    0x10034A1D0: "_X509ChainCheckPathWithOptions",
    0x1003469C4: "_CTEvaluateCertifiedChip",
    0x10034710C: "_CTEvaluateUcrtTestRoot",
    0x100329F34: "validateActivationDataSignature",
    0x1003213FC: "_getSessionActivationRecordFromData",
    0x10032F218: "handleActivationInfoWithSession",
    0x100340D54: "_mbdz5ztWyQD",
    0x1003413B8: "_xtiKg",
    0x100340EA8: "_TcswZQtsc8hw",
    0x1001EF8B8: "FSM",
    0x100200E74: "mega-fn",
    0x1002E8F18: "SecKeyVerifySite",
    0x100324A10: "certpath-verify-caller",
}
hits_d = 0
for segname in ("__DATA_CONST", "__DATA", "__AUTH_CONST", "__TEXT"):
    try:
        it = list(fixups.iter_fixups(segname))
    except Exception as e:  # noqa: BLE001
        L.append("   iter_fixups(%s) failed: %s" % (segname, e))
        continue
    for va, kind, payload in it:
        if kind in ("rebase", "auth") and payload in want:
            L.append("   %s [%s] %s -> %s" % (
                hex(va), segname, kind, want[payload]))
            hits_d += 1
L.append("   total: %d" % hits_d)

# --- [E] materialization scan ----------------------------------------------
L.append("")
L.append("[E] adrp+add materialization of 0-bl fns:")
mat_targets = [0x100342314, 0x100342038, 0x100341E34, 0x100344E6C,
               0x100344F38, 0x1003436A4, 0x100329F34]
mat_hits = 0
for seg in m.segments:
    nm = seg.get("name") or ""
    if nm not in ("__TEXT_EXEC", "__TEXT"):
        continue
    va0 = seg["vmaddr"]
    fsz = seg.get("filesize") or 0
    o0 = seg.get("fileoff") or 0
    blob = data[o0:o0 + fsz]
    adrp: dict[str, int] = {}
    for off in range(0, len(blob) - 3, 4):
        o = o0 + off
        ins = next(iter(md.disasm(data[o:o + 4], va0 + off)), None)
        if ins is None:
            continue
        ops = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) == 3 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            full = adrp[ops[0]] + int(ops[2][1:], 16)
            if full in mat_targets:
                # look ahead for blr/br/ret use of ops[0]
                use = ""
                for k in range(1, 8):
                    o2 = o + 4 * k
                    if o2 + 4 > o0 + fsz:
                        break
                    s2 = next(iter(md.disasm(data[o2:o2 + 4], va0 + off + 4 * k)),
                              None)
                    if s2 is None:
                        break
                    if s2.mnemonic in ("blr", "br") and s2.op_str.split(",")[0].strip() == ops[0]:
                        use = " -> %s %s" % (s2.mnemonic, s2.op_str)
                        break
                    if s2.mnemonic in ("bl", "ret", "b"):
                        break
                L.append("   %s adrp+add -> %s%s  | %s" % (
                    hex(va0 + off), hex(full), use, name_at(va0 + off)))
                mat_hits += 1
            adrp.pop(ops[0], None)
L.append("   total: %d" % mat_hits)

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate126-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
