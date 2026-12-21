"""gate145 -- crypto import call sites: SecKeyCreateRandomKey / random.

H1/H2 decisive: if generateSession/keygen calls SecKeyCreateRandomKey
(or SecRandomCopyBytes/CCRandomGenerateBytes), the ARS sign key is
device/SEP-held -> H2, Track A closes.

Sections:
  [A] resolve the 10 stub slots (0x1003facd0 etc) via fixups_got AND raw
      chained-fixup decode (read qword at slot, decode like got_binds)
  [B] build stub->import map for ALL __auth_stubs (0x10034e1fc..0x10034f4ec)
      by decoding each 0x10-byte stub -> slot -> name
  [C] find every bl/b to stubs whose import name matches
      SecKeyCreateRandomKey|SecRandomCopyBytes|CCRandomGenerateBytes|
      cccurve25519|cchkdf|SecKeyCreateWithData|aks_ -> print site + context
  [D] window 0x40 around each hit to see caller context

Evidence: lab/logs/gate145-out.txt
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


# --- [A] resolve the 10 slots ----------------------------------------------
L.append("[A] stub slot resolutions:")
slots = {0x10034EB6C: 0x1003FACD0, 0x10034EF0C: 0x1003FAA08,
         0x10034EC6C: 0x1003FAD50, 0x10034E87C: 0x1003FAB60,
         0x10034F04C: 0x1003FAAB0, 0x10034F12C: 0x1003FAEB0,
         0x10034F00C: 0x1003FAA90, 0x10034F11C: 0x1003FAEA8,
         0x10034F05C: 0x1003FAAB8, 0x10034E80C: 0x1003FAB28}
for stub, slot in slots.items():
    nm = fixups_got.get(slot)
    raw = None
    o = m.vm_to_off(slot)
    if o is not None:
        raw = struct.unpack_from("<Q", data, o)[0]
    L.append("   stub %s slot %s got=%s raw=%s" % (
        hex(stub), hex(slot), nm, hex(raw) if raw is not None else "?"))

# --- [B] full stub map ------------------------------------------------------
L.append("")
L.append("[B] building full __auth_stubs -> import map:")
STUB_LO, STUB_HI = 0x10034E1FC, 0x10034F4EC
stub_map = {}  # stub_va -> import_name
cur = STUB_LO
while cur < STUB_HI:
    insns = disasm_list(cur, min(cur + 0x14, STUB_HI))
    if not insns:
        cur += 4
        continue
    # decode: adrp x17/add x17/ldr x16,[x17]/braa
    adrp = {}
    slot = None
    for ins in insns:
        ops = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
        elif ins.mnemonic == "ldr" and "[" in ins.op_str:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q.strip() for q in inner.split(",")]
            base = parts[0]
            if base in adrp:
                off = int(parts[1].lstrip("#"), 0) if len(parts) >= 2 and \
                    parts[1].startswith("#") else 0
                slot = adrp[base] + off
        elif ins.mnemonic in ("braa", "br", "b"):
            break
    if slot is not None:
        nm = fixups_got.get(slot)
        if nm:
            stub_map[cur] = nm
    # advance: stub = 4 insns = 0x10
    cur += 0x10

L.append("   resolved %d stubs" % len(stub_map))
# show crypto-ish ones
crypto_kw = ("SecKey", "SecRandom", "CCRandom", "cccurve", "ccec", "ccrsa",
             "ccdigest", "ccsha", "cchkdf", "aks", "cchmac", "ccdh",
             "SecCertificate", "SecTrust", "SecItem")
crypto_stubs = {v: k for k, v in stub_map.items() if
                any(w in v for w in crypto_kw)}
L.append("   crypto-ish stubs (%d):" % len(crypto_stubs))
for nm, sv in sorted(crypto_stubs.items()):
    L.append("     %s = %s" % (hex(sv), nm))

# --- [C] find bl sites to those stubs --------------------------------------
L.append("")
L.append("[C] bl/b sites to crypto stubs:")
want = set(crypto_stubs.values())  # names
name_to_stub = {v: k for k, v in stub_map.items()}
hits = []
va_all = 0x100000000
o_all = m.vm_to_off(va_all)
blob_all = data[o_all:o_all + 0x3D0000]
for ins in md.disasm(blob_all, va_all):
    if ins.mnemonic in ("bl", "b"):
        try:
            t = int(ins.op_str.lstrip("#"), 16)
        except ValueError:
            continue
        nm = stub_map.get(t)
        if nm and any(w in nm for w in crypto_kw):
            hits.append((ins.address, t, nm))
L.append("   %d hits" % len(hits))
for site, tgt, nm in hits:
    L.append("     %s: bl %s = %s | %s" % (
        hex(site), hex(tgt), nm, name_at(site)))

# --- [D] context around each hit -------------------------------------------
L.append("")
L.append("[D] context (0x30 before) for each crypto bl:")
for site, tgt, nm in hits[:60]:
    L.append("   --- %s (%s) ---" % (hex(site), nm))
    for ins in disasm_list(max(0x100000000, site - 0x30), site + 4):
        mk = " <== HIT" if ins.address == site else ""
        L.append("     %s: %s %s%s" % (
            hex(ins.address), ins.mnemonic, ins.op_str, mk))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate145-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
