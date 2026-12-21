"""gate139 -- fixup-encoded CFString scan for activation key strings.

gate137/138: raw LE qword scan for chars VA 0x1003be867 found 0 hits and
adrp-page scan found 0 -- because the __cfstring struct ptr field is
chained-fixup encoded on disk (high bits carry flags). Decode like
fixups.py: masked low-32 (+0x100000000) match.

Sections:
  [A] scan all data qwords where (v & 0xFFFFFFFF) == 0x003be867
      (signActRequest chars) -> find __cfstring struct(s)
  [B] for each struct found: find code xrefs (adrp+add / adrp+ldr) to
      the struct VA -> identify producer/reader functions
  [C] same for RKSignature chars (find via cstring search 'RKSignature'
      -> actually kMARKSymbol already known: struct referenced by
      block .202 at 0x10032b1e4 add #0xac0 -> 0x1003d1ac0) -- verify
      the decode method works on a KNOWN key first (kMARKSignature
      chars ptr must decode from struct at whatever)
  [D] window _create_activation_info 0x1002ddffc..0x1002de400 head
      (does it call the sign helper 0x1001a7ac8?)

Evidence: lab/logs/gate139-out.txt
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


def va_of(off: int):
    for seg in m.segments:
        o0 = seg.get("fileoff") or 0
        fsz = seg.get("filesize") or 0
        if o0 <= off < o0 + fsz:
            return (seg.get("vmaddr") or 0) + (off - o0)
    return None


# cstring -> VA helpers
def find_cstr(s: bytes):
    out = []
    start = 0
    pat = s + b"\x00"
    while True:
        i = data.find(pat, start)
        if i < 0:
            break
        out.append(i)
        start = i + 1
    return out


# --- [C] FIRST: validate decode method on known key -----------------------
# kMARKSignature global @ 0x1003d1ac0 (from syms). block .202 does
# adrp 0x1003d1000 + add #0xac0 -> ldr x2,[x8] : x2 = CFString struct VA.
# We cannot get runtime value, but we CAN find the __cfstring struct by
# scanning for chars ptr of 'RKSignature' cstring.
L.append("[C] decode-method validation:")
rk_offs = find_cstr(b"RKSignature")
L.append("   'RKSignature' cstring fileoffs: %s" % [hex(o) for o in rk_offs])
rk_chars_vas = [va_of(o) for o in rk_offs]
L.append("   chars VAs: %s" % [hex(v) for v in rk_chars_vas if v])

sa_offs = find_cstr(b"signActRequest")
sa_chars = [va_of(o) for o in sa_offs]
L.append("   'signActRequest' chars VAs: %s" % [hex(v) for v in sa_chars if v])

fp_offs = find_cstr(b"FairPlaySignature")
fp_chars = [va_of(o) for o in fp_offs]
L.append("   'FairPlaySignature' chars VAs: %s" % [hex(v) for v in fp_chars if v])

fc_offs = find_cstr(b"FairPlayCertChain")
fc_chars = [va_of(o) for o in fc_offs]
L.append("   'FairPlayCertChain' chars VAs: %s" % [hex(v) for v in fc_chars if v])

targets = {}  # chars_va -> label
for v in rk_chars_vas:
    if v:
        targets[v] = "RKSignature"
for v in sa_chars:
    if v:
        targets[v] = "signActRequest"
for v in fp_chars:
    if v:
        targets[v] = "FairPlaySignature"

# --- [A] scan qwords with matching low-32 ---------------------------------
L.append("")
L.append("[A] fixup-encoded ptr scan (low32 match) in data segments:")
struct_hits = []  # (struct_va, chars_va, label)
for seg in m.segments:
    nm = seg.get("name") or ""
    va0 = seg.get("vmaddr") or 0
    fsz = seg.get("filesize") or 0
    o0 = seg.get("fileoff") or 0
    if fsz == 0 or fsz > 0x400000:
        continue
    blob = data[o0:o0 + fsz]
    for off in range(0, len(blob) - 7, 8):
        v = struct.unpack_from("<Q", blob, off)[0]
        low = v & 0xFFFFFFFF
        if low in {t & 0xFFFFFFFF for t in targets}:
            # candidate ptr field; struct = this qword - 16 (ptr at +16)
            # verify: struct base = off-16, flags field at +8, isa at +0
            if off >= 16:
                isa = struct.unpack_from("<Q", blob, off - 16)[0]
                flags = struct.unpack_from("<Q", blob, off - 8)[0]
                ln = struct.unpack_from("<Q", blob, off + 8)[0]
                sv = va0 + off - 16
                # isa should look like a class ptr (0x100xxxxx) raw or encoded
                L.append(
                    "   ptr-field %s v=%s low=%s | struct %s isa=%s flags=%s len=%s"
                    " seg=%s" % (
                        hex(va0 + off), hex(v), hex(low), hex(sv),
                        hex(isa), hex(flags), hex(ln), nm))
                struct_hits.append((sv, low, isa, flags, ln, nm))

# --- [B] xrefs to struct VAs ----------------------------------------------
L.append("")
L.append("[B] code xrefs to candidate struct VAs:")
want = {sv for sv, _, _, _, _, _ in struct_hits}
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
                sites[t].append(("add", ins.address))
        elif ins.mnemonic == "ldr" and "[" in ins.op_str and ops[0] in adrp:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q.strip() for q in inner.split(",")]
            if parts[0] in adrp and len(parts) >= 2 and parts[1].startswith("#"):
                t = adrp[parts[0]] + int(parts[1].lstrip("#"), 0)
                if t in want:
                    sites[t].append(("ldr", ins.address))
    for sv in sorted(want):
        L.append("   struct %s: %d xrefs" % (hex(sv), len(sites[sv])))
        for kind, a in sites[sv][:20]:
            L.append("     %s %s | %s" % (kind, hex(a), name_at(a)))

# --- [D] _create_activation_info head -------------------------------------
L.append("")
L.append("[D] _create_activation_info 0x1002ddffc..0x1002de300:")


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


adrp: dict = dict()
for ins in disasm_list(0x1002DDFFC, 0x1002DE300):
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
    L.append("    %s: %s %s%s" % (hex(ins.address), ins.mnemonic, ins.op_str, note))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate139-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
