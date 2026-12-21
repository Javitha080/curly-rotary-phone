"""gate133 -- full-text import-stub census: does the verify chain call ANY import?

gate130: no P-256/SHA/MD5 constants anywhere in the binary (raw scan).
gate131: worker 0x1002868ac region (96KB) has 0 bls to stubs.
gate127 [C] crypto-stub inventory was EMPTY (tooling gap: segments-with-"stub"
match fails because __auth_stubs is a SECTION, not a segment).

This gate:
  [A] section inventory (m.sections) -> auth/objc stub ranges
  [B] decode every __auth_stubs entry -> got_binds name (stub_addr -> name)
  [C] raw BL scan of whole __text (0x100000000..0x1003d0000):
        - histogram of import calls by name (top 80)
        - import bl sites per region of interest:
            R1 0x1001a0000..0x1001f0000  siteC + FSM head
            R2 0x1001f0000..0x10020c000  island + mega-fn
            R3 0x100280000..0x100298000  worker
            R4 0x100320000..0x100330000  session mgmt
            R5 0x100340000..0x100353000  crypto cluster
        - objc-stub bl counts per region
  [D] verdict lines: crypto-ish import names found anywhere + their sites

Evidence: lab/logs/gate133-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys
from collections import Counter, defaultdict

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


# --- [A] section inventory ---------------------------------------------------
L.append("[A] sections (name, seg, addr, size):")
auth_range = None
objc_range = None
for s in m.sections:
    nm = s.get("name") or ""
    seg = s.get("seg") or ""
    addr = s.get("addr") or 0
    size = s.get("size") or 0
    if "stub" in nm:
        L.append("   %-20s %-12s %s size=%s" % (nm, seg, hex(addr), hex(size)))
        if nm == "__auth_stubs":
            auth_range = (addr, addr + size)
        if nm == "__objc_stubs":
            objc_range = (addr, addr + size)

# --- [B] decode auth stubs ---------------------------------------------------
stub_name: dict[int, str] = {}
if auth_range:
    a0, a1 = auth_range
    L.append("")
    L.append("[B] auth stubs %s..%s:" % (hex(a0), hex(a1)))
    va = a0
    while va < a1:
        o = m.vm_to_off(va)
        if o is None:
            va += 4
            continue
        ins0 = next(iter(md.disasm(data[o:o + 4], va)), None)
        if ins0 is None or ins0.mnemonic != "adrp":
            va += 4
            continue
        # stub entry = adrp ... ldr [got] ... braa/br; decode forward
        regs: dict[str, int] = {}
        slot = None
        end = va
        for k in range(6):
            oo = m.vm_to_off(va + 4 * k)
            if oo is None:
                break
            ins = next(iter(md.disasm(data[oo:oo + 4], va + 4 * k)), None)
            if ins is None:
                break
            ops = [x.strip() for x in ins.op_str.split(",")]
            if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                    and ops[0] in regs and ops[1] in regs:
                regs[ops[0]] = regs[ops[1]] + int(ops[2][1:], 16)
            elif ins.mnemonic == "ldr" and "[" in ins.op_str:
                inner = ins.op_str.split("[")[1].split("]")[0]
                parts = [q.strip() for q in inner.split(",")]
                base = parts[0]
                if base in regs:
                    g = regs[base]
                    if len(parts) >= 2 and parts[1].startswith("#"):
                        g += int(parts[1].lstrip("#"), 0)
                    if g in fixups_got and slot is None:
                        slot = g
            if ins.mnemonic in ("braa", "br", "b", "ret", "retaa", "retab"):
                end = ins.address + ins.size
                break
            end = ins.address + ins.size
        nm = fixups_got.get(slot) if slot else None
        stub_name[va] = nm or ("?" + hex(va))
        va = max(end, va + 4)
    L.append("   decoded %d stubs" % len(stub_name))
    # print crypto-ish names
    crypto_kw = ("SecKey", "cc", "CC", "aks", "AKS", "sha", "SHA", "hmac",
                 "HMAC", "ecdsa", "ECDSA", "rsa", "RSA", "Digest", "digest",
                 "sign", "Sign", "verify", "Verify", "Cert", "cert", "X509",
                 "CMS", "memcmp", "bcmp", "Random", "random", "SecRandom")
    hits = [(a, n) for a, n in sorted(stub_name.items())
            if n and not n.startswith("?") and any(k in n for k in crypto_kw)]
    L.append("   crypto-ish imports (%d):" % len(hits))
    for a, n in hits:
        L.append("     %s %s" % (hex(a), n))

# reverse map name -> stub addr
name_stub: dict[str, int] = {n: a for a, n in stub_name.items()
                             if n and not n.startswith("?")}

# --- [C] full text BL scan ---------------------------------------------------
TEXT_A, TEXT_B = 0x100000000, 0x1003D0000
o0 = m.vm_to_off(TEXT_A)
blob = data[o0:o0 + (TEXT_B - TEXT_A)]

auth_rng = auth_range or (0, 0)
objc_rng = objc_range or (0, 0)

imp_hist: Counter = Counter()
imp_sites: dict[str, list[int]] = defaultdict(list)
objc_by_region: Counter = Counter()
regions = [
    ("R1 siteC+FSM", 0x1001A0000, 0x1001F0000),
    ("R2 island+mega", 0x1001F0000, 0x10020C000),
    ("R3 worker", 0x100280000, 0x100298000),
    ("R4 session", 0x100320000, 0x100330000),
    ("R5 crypto-cluster", 0x100340000, 0x100353000),
]
region_imp: dict[str, list[tuple[int, str]]] = defaultdict(list)

for off in range(0, len(blob) - 3, 4):
    w = struct.unpack_from("<I", blob, off)[0]
    if (w & 0xFC000000) != 0x94000000:
        continue
    imm = w & 0x03FFFFFF
    if imm & 0x02000000:
        imm -= 0x04000000
    site = TEXT_A + off
    tgt = site + imm * 4
    if auth_rng[0] <= tgt < auth_rng[1]:
        nm = stub_name.get(tgt) or fixups_got.get(tgt) or hex(tgt)
        imp_hist[nm] += 1
        imp_sites[nm].append(site)
        for rname, ra, rb in regions:
            if ra <= site < rb:
                region_imp[rname].append((site, nm))
    elif objc_rng[0] <= tgt < objc_rng[1]:
        for rname, ra, rb in regions:
            if ra <= site < rb:
                objc_by_region[rname] += 1

L.append("")
L.append("[C] import-call histogram (top 80 of %d distinct):"
         % len(imp_hist))
for nm, n in imp_hist.most_common(80):
    L.append("   %-52s x%d" % (nm, n))

L.append("")
L.append("[C2] import bl sites per region:")
for rname, _, _ in regions:
    lst = region_imp.get(rname) or []
    L.append("   %s: %d import bls" % (rname, len(lst)))
    for site, nm in lst[:60]:
        L.append("     %s -> %s | %s" % (hex(site), nm, name_at(site)))
    if len(lst) > 60:
        L.append("     ... +%d more" % (len(lst) - 60))
    L.append("     objc-stub bls: %d" % objc_by_region.get(rname, 0))

# --- [D] verdict -------------------------------------------------------------
L.append("")
L.append("[D] verdict inputs:")
crypto_names = [nm for nm in imp_hist
                if any(k in nm for k in (
                    "SecKey", "ccsha", "cchmac", "ccECDSA", "ccrsa", "CCECC",
                    "aks_", "SecRandom", "CCDigest", "CCCryptor", "ccsha",
                    "SecCertificate", "SecTrust"))]
if crypto_names:
    L.append("   crypto imports CALLED somewhere: %s"
             % ", ".join(sorted(crypto_names)))
    for nm in sorted(crypto_names):
        for s in imp_sites[nm][:20]:
            L.append("     %s @ %s | %s" % (nm, hex(s), name_at(s)))
else:
    L.append("   NO crypto imports called anywhere in __text")
# verify-chain-specific
for nm in sorted(imp_hist):
    if "memcmp" in nm or "bcmp" in nm:
        L.append("   %s x%d; in-region sites:" % (nm, imp_hist[nm]))
        for s in imp_sites[nm]:
            for rname, ra, rb in regions:
                if ra <= s < rb:
                    L.append("     %s @ %s | %s" % (nm, hex(s), name_at(s)))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate133-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
