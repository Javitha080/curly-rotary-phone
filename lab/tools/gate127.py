"""gate127 -- enumerate dispatch-table handlers + crypto import callers.

gate126: crypto cluster = X509 cert-path only (key-type switch in
_X509CertificateCheckSignature*). ARS message-sig verify call still
unidentified. FSM/mega-fn reach handlers via div-mod slots in the table
at 0x1003e3fb0 (FSM idx 0x7af, siteC idx 0x80a per gate91d).

Sections:
  [A] kMA pointer-slot decode: fixups.slot(0x1003d17xx..0x1003d1bxx)
      -> rebase target -> cfstring_at  (kMASessionKeyResponse etc. names)
  [B] dispatch table dump 0x1003e3fb0..0x1003e9000: decode every slot
      (fixups.slot), collect unique handler targets + names + sample idx
  [C] crypto import inventory: enumerate __auth_stubs, stub_got name each,
      filter crypto keywords -> raw BL scan for callers of those stubs AND
      of local crypto-range fns (0x100340000..0x10034b000, 0x100000000..0x100006000)
  [D] raw BL callers: _X509CertificateCheckSignatureDigest 0x10034841c,
      _CMSVerify 0x100344f38, _CMSParseContentInfoSignedDataWithOptions 0x1003436a4

Evidence: lab/logs/gate127-out.txt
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


def stub_got(tva: int) -> str | None:
    try:
        regs: dict[str, int] = {}
        for k in range(4):
            o = m.vm_to_off(tva + 4 * k)
            if o is None:
                return None
            ins = next(iter(md.disasm(data[o:o + 4], tva + 4 * k)), None)
            if ins is None:
                return None
            ops = [x.strip() for x in ins.op_str.split(",")]
            if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                    and ops[0] in regs and ops[1] in regs:
                regs[ops[0]] = regs[ops[1]] + int(ops[2][1:], 16)
            elif ins.mnemonic == "ldr" and "[" in ins.op_str:
                base = ins.op_str.split("[")[1].split(",")[0].strip().rstrip("]")
                if base in regs:
                    g = regs[base]
                    if "#0x" in ins.op_str:
                        g += int(ins.op_str.split("#")[1].split("]")[0], 16)
                    nm = fixups_got.get(g)
                    if nm:
                        return nm
        return None
    except Exception:  # noqa: BLE001
        return None


# --- [A] kMA slot decode ----------------------------------------------------
L.append("[A] kMA pointer slots:")
for va in list(range(0x1003D1B60, 0x1003D1BF0, 8)) + [0x1003D1730]:
    sl = fixups.slot(va)
    if sl is None:
        continue
    out = "%s slot=%s" % (hex(va), sl)
    if sl[0] in ("rebase", "auth"):
        s = fixups.cfstring_at(sl[1])
        if s:
            out += " cfstring=%r" % s
        else:
            out += " name=%s" % name_at(sl[1])
    L.append("   " + out)

# --- [B] dispatch table -----------------------------------------------------
L.append("")
L.append("[B] dispatch table 0x1003e3fb0..0x1003e9000:")
targets: dict[int, list[int]] = {}
cur = 0x1003E3FB0
while cur < 0x1003E9000:
    sl = fixups.slot(cur)
    if sl and sl[0] in ("rebase", "auth") and 0x100000000 <= sl[1] < 0x100400000:
        targets.setdefault(sl[1], []).append(cur)
    cur += 8
L.append("   unique handler targets: %d (slots: %d)" % (
    len(targets), sum(len(v) for v in targets.values())))
for t in sorted(targets):
    slots = targets[t]
    L.append("   %s  n=%-3d slot0=%s  %s" % (
        hex(t), len(slots), hex(slots[0]), name_at(t)))

# --- [C] crypto import callers ---------------------------------------------
L.append("")
L.append("[C] crypto stub inventory + callers:")
KW = ("ECDSA", "ECC", "RSA", "SecKey", "Digest", "SHA", "Sign", "Verify",
      "CMS", "X509", "Trust", "Cert", "CTEvaluate", "SecCertificate",
      "SecStaticKey", "SecKeyRaw", "PKCS", "Digest")
crypto_stubs: dict[int, str] = {}
for seg in m.segments:
    if (seg.get("name") or "") != "__auth_stubs":
        continue
    va0 = seg["vmaddr"]
    sz = seg.get("vmsize") or 0
    cur2 = va0
    while cur2 < va0 + sz:
        nm = stub_got(cur2)
        if nm and (any(k in nm for k in KW)
                   or (nm.startswith("cc") and len(nm) > 2
                       and nm[2].isupper())):
            crypto_stubs[cur2] = nm
        cur2 += 16
for va, nm in sorted(crypto_stubs.items()):
    L.append("   stub %s %s" % (hex(va), nm))

# raw BL scan for crypto stubs + local crypto ranges
local_ranges = [(0x100340000, 0x10034B000), (0x100000000, 0x100006000)]
hits: list[tuple[int, int, str]] = []  # (site, target, label)
for seg in m.segments:
    nm2 = seg.get("name") or ""
    if nm2 not in ("__TEXT_EXEC", "__TEXT"):
        continue
    va0 = seg["vmaddr"]
    fsz = seg.get("filesize") or 0
    o0 = seg.get("fileoff") or 0
    blob = data[o0:o0 + fsz]
    for off in range(0, len(blob) - 3, 4):
        w = struct.unpack_from("<I", blob, off)[0]
        if (w & 0xFC000000) != 0x94000000:
            continue
        imm = w & 0x03FFFFFF
        if imm & 0x02000000:
            imm -= 0x04000000
        site = va0 + off
        tgt = site + imm * 4
        if tgt in crypto_stubs:
            hits.append((site, tgt, crypto_stubs[tgt]))
        elif any(a <= tgt < b for a, b in local_ranges):
            hits.append((site, tgt, name_at(tgt)))
L.append("   crypto-range/stub bl sites: %d" % len(hits))
for site, tgt, lbl in sorted(hits):
    L.append("     %s -> %s %s  | %s" % (
        hex(site), hex(tgt), lbl, name_at(site)))

# --- [D] cert-tree roots ----------------------------------------------------
L.append("")
L.append("[D] extra raw BL caller targets:")
extra = {
    0x10034841C: "_X509CertificateCheckSignatureDigest",
    0x100344F38: "_CMSVerify",
    0x1003436A4: "_CMSParseContentInfoSignedDataWithOptions",
    0x100345614 - 0x268: "_CMSParseImplicitCertificateSet",
}
for t, tn in extra.items():
    cs = []
    for seg in m.segments:
        nm3 = seg.get("name") or ""
        if nm3 not in ("__TEXT_EXEC", "__TEXT"):
            continue
        va0 = seg["vmaddr"]
        fsz = seg.get("filesize") or 0
        o0 = seg.get("fileoff") or 0
        blob = data[o0:o0 + fsz]
        for off in range(0, len(blob) - 3, 4):
            w = struct.unpack_from("<I", blob, off)[0]
            if (w & 0xFC000000) != 0x94000000:
                continue
            imm = w & 0x03FFFFFF
            if imm & 0x02000000:
                imm -= 0x04000000
            site = va0 + off
            if site + imm * 4 == t:
                cs.append(site)
    L.append("   %s %s: %d" % (hex(t), tn, len(cs)))
    for c in cs[:16]:
        L.append("     %s  %s" % (hex(c), name_at(c)))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate127-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
