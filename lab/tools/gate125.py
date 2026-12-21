"""gate125 -- raw BL-word caller scan (desync-proof) + kMA key names + windows.

Why: find_bls (chunked capstone) proved unreliable (missed known caller
0x1003296e4 of 0x10034f180). Raw scan = every 4-aligned word, decode BL
immediate arithmetically, no disassembly needed.

Sections:
  [A] raw BL callers for crypto/session targets (names inline)
  [B] for setter 0x10034f180 callers: extract w1/w2 immediates (field map)
  [C] CFString decode of kMA* constants -> actual handshake dict key names
      (kMASessionKeyResponse 0x1003d1b90, kMAServerSessionKey 0x1003d1b78,
       kMASessionSUInfo 0x1003d1b98, kMASessionKeyRequest 0x1003d1b88,
       kMASessionSignatureKey 0x1003d1bd0, kMASessionSignaturePublicKey
       0x1003d1bc8, kMASessionIngestBody 0x1003d1bd8, kMASessionOverrideURL
       0x1003d1730 + neighbours 0x1003d1b60..0x1003d1bf0 step 8)
  [D] window _Y2Zxt ptr-write 0x10007f840..0x10007f8a0
  [E] window _X509CertificateParseImplicit pair-write 0x1000034d0..0x100003540

Evidence: lab/logs/gate125-out.txt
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


TARGETS = {
    0x100342314: "_validateSignatureEC",
    0x100342038: "_validateSignatureRSA",
    0x100341E34: "_validateSignaturePQCComposite",
    0x100344DDC: "_validateSignerInfo",
    0x10034F180: "setter-0x38?",
    0x1003413B8: "_xtiKg",
    0x100340D54: "_mbdz5ztWyQD",
    0x100340EA8: "_TcswZQtsc8hw(keygen-wrap)",
    0x100003210: "_X509CertificateParseImplicit",
    0x100348168: "_X509CertificateParseSPKI",
    0x1003488D4: "_X509CertificateCheckSignatureWithPublicKey",
    0x1003128A8: "_load_identity",
    0x10034CE14: "_aks_ref_key_create_with_blob",
    0x10034E54C: "_SecItemCopyMatching",
    0x100324014: "_verify_activation_record_certificates",
    0x100325068: "_verify_activation_record",
    0x100329F34: "validateActivationDataSignature",
    0x100343968: "_CMSParseSignedData",
    0x100343DD4: "_CMSParseSignerInfos",
    0x100344E6C: "_validateSignerInfoAndChain",
}

# --- raw BL scan ------------------------------------------------------------
callers: dict[int, list[int]] = {t: [] for t in TARGETS}
n_words = 0
for seg in m.segments:
    nm = seg.get("name") or ""
    if nm not in ("__TEXT_EXEC", "__TEXT"):
        continue
    va0 = seg["vmaddr"]
    fsz = seg.get("filesize") or 0
    o0 = seg.get("fileoff") or 0
    blob = data[o0:o0 + fsz]
    for off in range(0, len(blob) - 3, 4):
        w = struct.unpack_from("<I", blob, off)[0]
        n_words += 1
        if (w & 0xFC000000) != 0x94000000:
            continue
        imm = w & 0x03FFFFFF
        if imm & 0x02000000:
            imm -= 0x04000000
        tgt = va0 + off + imm * 4
        if tgt in callers:
            callers[tgt].append(va0 + off)

L.append("[A] raw BL caller scan (%d words):" % n_words)
for t, tn in TARGETS.items():
    cs = callers[t]
    L.append("  %s %s: %d" % (hex(t), tn, len(cs)))
    for c in cs[:20]:
        L.append("    %s  %s" % (hex(c), name_at(c)))
    if len(cs) > 20:
        L.append("    ... %d more" % (len(cs) - 20))

# --- [B] setter caller w1/w2 immediates ------------------------------------
L.append("")
L.append("[B] setter 0x10034f180 caller arg immediates:")
for c in callers[0x10034F180]:
    found = []
    for k in range(1, 17):
        o = m.vm_to_off(c - 4 * k)
        if o is None:
            continue
        s = next(iter(md.disasm(data[o:o + 4], c - 4 * k)), None)
        if s is None:
            continue
        if s.mnemonic in ("b", "ret", "br", "cbz", "cbnz", "tbz", "tbnz"):
            break
        if s.mnemonic == "mov":
            toks = [x.strip() for x in s.op_str.split(",")]
            if len(toks) == 2 and toks[1].startswith("#"):
                found.append("%s=%s" % (toks[0], toks[1]))
    L.append("  caller %s %s  args: %s" % (
        hex(c), name_at(c), ", ".join(found[-6:])))

# --- [C] CFString kMA names ------------------------------------------------
L.append("")
L.append("[C] kMA* CFString decode:")


def cfstr(va: int) -> str | None:
    o = m.vm_to_off(va)
    if o is None:
        return None
    try:
        isa, ln, ptr = struct.unpack_from("<3Q", data, o)
    except struct.error:
        return None
    if ln == 0 or ln > 4096:
        return None
    o2 = m.vm_to_off(ptr)
    if o2 is not None:
        b = data[o2:o2 + ln]
        try:
            return b.decode("utf-8")
        except UnicodeDecodeError:
            pass
    # inline fallback: chars packed into the struct tail
    b = data[o + 16:o + 16 + ln]
    try:
        s = b.decode("utf-8")
        if s.isprintable():
            return s
    except UnicodeDecodeError:
        pass
    return None


for va in range(0x1003D1720, 0x1003D1C00, 8):
    s = cfstr(va)
    if s:
        L.append("  %s: %r" % (hex(va), s))

# --- windows ---------------------------------------------------------------
def window(va: int, end: int, label: str) -> list[str]:
    out = ["[%s] %s..%s:" % (label, hex(va), hex(end))]
    cur = va
    adrp: dict[str, int] = {}
    while cur < end:
        o = m.vm_to_off(cur)
        if o is None:
            out.append("    %s: <gap>" % hex(cur))
            cur += 4
            continue
        ins = next(iter(md.disasm(data[o:o + 4], cur)), None)
        if ins is None:
            out.append("    %s: .long" % hex(cur))
            cur += 4
            continue
        ops = [x.strip() for x in ins.op_str.split(",")]
        note = ""
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
        elif ins.mnemonic == "ldr" and "[" in ins.op_str:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q2.strip() for q2 in inner.split(",")]
            if parts[0] in adrp:
                base = adrp[parts[0]]
                if len(parts) == 2 and parts[1].startswith("#0x"):
                    base += int(parts[1].lstrip("#"), 16)
                o2 = m.vm_to_off(base)
                if o2 is not None:
                    v = struct.unpack_from("<Q", data, o2)[0]
                    note = "  ; [%s] = %s" % (hex(base), hex(v))
                adrp.pop(ops[0], None)
            else:
                adrp.pop(ops[0], None)
        elif ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                nm = fixups_got.get(t)
                note = "  ; -> %s %s" % (hex(t), nm or name_at(t))
            except ValueError:
                pass
        elif ins.mnemonic in ("str", "stp", "stur", "strb", "strh"):
            note += "  ; **STORE**"
        if "#0x58" in ins.op_str:
            note += "  <== +0x58"
        out.append("    %s: %s %s%s" % (hex(cur), ins.mnemonic, ins.op_str, note))
        cur += 4
    out.append("")
    return out


all_lines: list[str] = []
all_lines += window(0x10007F840, 0x10007F8A0, "D _Y2Zxt +0x58 ptr write")
all_lines += window(0x1000034D0, 0x100003540, "E X509 pair write")

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate125-out.txt")
outp.write_text("\n".join(L + all_lines), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L) + len(all_lines), outp))
