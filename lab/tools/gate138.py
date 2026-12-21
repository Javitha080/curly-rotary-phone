"""gate138 -- signActRequest reference mechanism + response-assembly block.

gate137: 0 CFString struct hits, 0 adrp+add xrefs for chars @ 0x1003be867.
But the actinfo response DOES contain the key 'signActRequest'. So it is
referenced somehow. Possibilities:
  (a) raw LEA: adrp+add where add imm is 0x867 (page 0x1003be000) -- the
      gate135 scan tracked adrp across the WHOLE text linearly and may have
      desynced in OLLVM regions; re-scan just the createTunnel1 blocks
  (b) the string lives inside a bigger literal (e.g. "signActRequest: %@")
      referenced at a different VA -- find the NUL-terminated run
  (c) via __cfstring with ptr encoded (auth bit / PAC) -- raw qword scan

Sections:
  [A] raw byte scan: all occurrences of LE qword 0x1003be867 in file
  [B] context around cstring 0x1003be867 (what strings neighbor it)
  [C] adrp-page scan: every adrp producing 0x1003be000 in whole text,
      with the next 4 insns (to see the add imm)
  [D] window block .202 0x10032ae00..0x10032b200 (response assembly)
  [E] window block _2 0x10032b9b8..0x10032bc00

Evidence: lab/logs/gate138-out.txt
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
        # raw cstring check at t
        po2 = m.vm_to_off(t)
        if po2 is not None:
            end = data.find(b"\x00", po2, po2 + 120)
            if end > po2:
                try:
                    txt = data[po2:end].decode("utf-8")
                    if txt.isprintable() and len(txt) > 2:
                        return "  ; STR %r" % txt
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


TARGET = 0x1003BE867

# --- [A] raw LE qword scan --------------------------------------------------
L.append("[A] raw LE qword 0x1003be867 occurrences in file:")
pat = struct.pack("<Q", TARGET)
hits = []
start = 0
while True:
    i = data.find(pat, start)
    if i < 0:
        break
    hits.append(i)
    start = i + 1
L.append("   %d hits" % len(hits))
for off in hits:
    # map to VA
    va = None
    for seg in m.segments:
        o0 = seg.get("fileoff") or 0
        fsz = seg.get("filesize") or 0
        if o0 <= off < o0 + fsz:
            va = (seg.get("vmaddr") or 0) + (off - o0)
            break
    L.append("     fileoff %s va=%s | %s" % (
        hex(off), hex(va) if va else "?", name_at(va) if va else "?"))

# --- [B] cstring neighborhood ------------------------------------------------
L.append("")
L.append("[B] cstring neighborhood around 0x1003be867:")
o = m.vm_to_off(TARGET)
if o is not None:
    # walk back to previous NUL
    s = o
    while s > 0 and data[s - 1] != 0:
        s -= 1
    e = data.find(b"\x00", o)
    L.append("   run: %r" % data[s:e + 1])
    # print surrounding strings
    ctx0 = max(0, s - 200)
    chunk = data[ctx0:e + 200]
    parts = chunk.split(b"\x00")
    off2 = ctx0
    for pt in parts:
        if pt and all(32 <= c < 127 for c in pt) and len(pt) > 3:
            L.append("     %s %r" % (hex(0x100000000 + 0x3be000 + (off2 - m.vm_to_off(0x1003be000))
                                        if m.vm_to_off(0x1003be000) else 0), pt))
        off2 += len(pt) + 1

# --- [C] adrp-page scan ------------------------------------------------------
L.append("")
L.append("[C] adrp producing page 0x1003be000 (whole text):")
va0 = 0x100000000
o_all = m.vm_to_off(va0)
blob_all = data[o_all:o_all + 0x3D0000]
adrp_regs: dict[str, int] = {}
count = 0
for ins in md.disasm(blob_all, va0):
    ops = [x.strip() for x in ins.op_str.split(",")]
    if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
        page = int(ops[1][1:], 16)
        adrp_regs[ops[0]] = page
        if page == 0x1003BE000:
            count += 1
            L.append("   %s adrp %s, #0x1003be000 | %s" % (
                hex(ins.address), ops[0], name_at(ins.address)))
            # show next 4 instructions
            nxt = list(md.disasm(
                blob_all[ins.address - va0 + 4:ins.address - va0 + 24],
                ins.address + 4))
            for n2 in nxt[:4]:
                L.append("       %s: %s %s" % (
                    hex(n2.address), n2.mnemonic, n2.op_str))
    elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
            and ops[0] in adrp_regs and ops[1] in adrp_regs:
        t = adrp_regs[ops[1]] + int(ops[2][1:], 16)
        adrp_regs[ops[0]] = t
        if t == TARGET:
            L.append("   %s add -> EXACT 0x1003be867 | %s" % (
                hex(ins.address), name_at(ins.address)))
L.append("   adrp-page hits: %d" % count)

# --- [D] block .202 ----------------------------------------------------------
window(0x10032AE00, 0x10032B200,
       "[D] block .202 0x10032ae00..0x10032b200 (response assembly):")

# --- [E] block _2 ------------------------------------------------------------
window(0x10032B9B8, 0x10032BC00,
       "[E] block _2 0x10032b9b8..0x10032bc00:")

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate138-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
