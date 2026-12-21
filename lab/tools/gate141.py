"""gate141 -- kMA cell encoding + trampoline frame setup + worker inner obj.

gate140 [A] filter bug: cells encode as (diversity<<32)|low32 which my
range check rejected. This time:
  [A] dump raw qwords 0x1003d1a00..0x1003d1b40 (known kMA actinfo-key
      cell block from block .202) with low32 decoded against known
      cstring VAs / cfstring struct VAs
  [B] relaxed cell scan: every data-seg qword with
      (v & 0xFFFFFFFF) == struct_low32 for the 3 structs, print raw v
  [C] window trampoline _mbdz5ztWyQD 0x100340d54..0x100341050 -- frame
      field stores (+8/+0x10..+0x38): what fills frame+0x38 (the
      worker's verify-data ptr)?
  [D] window worker 0x100286b80..0x100286c70 (inner-obj setup around
      str xzr,[x21,#0x38] @0x100286bf0)

Evidence: lab/logs/gate141-out.txt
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


# known VAs for decoding: cstrings + cfstring structs
KNOWN = {}
for s, va in [("FairPlaySignature", 0x1003BE5DB), ("RKSignature", 0x1003BE6DA),
              ("signActRequest", 0x1003BE867),
              ("FairPlayCertChain", 0x1003BE5ED)]:
    KNOWN[va & 0xFFFFFFFF] = "cstr:" + s
for s, va in [("FairPlaySignature", 0x1003F5348), ("RKSignature", 0x1003F5548),
              ("signActRequest", 0x1003F5828)]:
    KNOWN[va & 0xFFFFFFFF] = "cfstr:" + s
# also decode via full cstring at low32|0x100000000


def decode_q(v: int) -> str:
    low = v & 0xFFFFFFFF
    if low in KNOWN:
        return KNOWN[low]
    # try cstring at 0x100000000|low
    va = 0x100000000 | low
    o = m.vm_to_off(va)
    if o is not None and 0 < low < 0x400000:
        end = data.find(b"\x00", o, o + 80)
        if end > o:
            try:
                t = data[o:end].decode("ascii")
                if t.isprintable() and len(t) > 2:
                    return "cstr:%r" % t
            except UnicodeDecodeError:
                pass
    return ""


# --- [A] dump kMA cell block -------------------------------------------------
L.append("[A] raw qwords 0x1003d1a00..0x1003d1b40:")
o = m.vm_to_off(0x1003D1A00)
blob = data[o:o + 0x140]
for i in range(0, len(blob), 8):
    v = struct.unpack_from("<Q", blob, i)[0]
    va = 0x1003D1A00 + i
    dec = decode_q(v)
    sym = name_at(va)
    if v != 0:
        L.append("   %s: %016x  %s  %s" % (hex(va), v, dec, sym))

# --- [B] relaxed cell scan ---------------------------------------------------
L.append("")
L.append("[B] relaxed cell scan (low32 == struct low32):")
STRUCT_LOWS = {0x1003F5348 & 0xFFFFFFFF: "FairPlaySignature",
               0x1003F5548 & 0xFFFFFFFF: "RKSignature",
               0x1003F5828 & 0xFFFFFFFF: "signActRequest"}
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
        if low in STRUCT_LOWS:
            cell = va0 + off
            L.append("   cell %s v=%016x -> %s seg=%s | %s" % (
                hex(cell), v, STRUCT_LOWS[low], nm, name_at(cell)))


# --- helpers ----------------------------------------------------------------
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
        dec = decode_q(0x1000000000000000 | (t & 0xFFFFFFFF)) \
            if (t & 0xFFFFFFFF) in KNOWN else ""
        if not dec:
            fo = m.vm_to_off(t)
            if fo is not None and fo + 32 <= len(data):
                _isa, _fl, ptr, ln = struct.unpack_from("<QQQQ", data, fo)
                p2 = ptr & 0xFFFFFFFF
                if 0x100000 <= p2 < 0x400000 and 0 < ln < 300:
                    po = m.vm_to_off(0x100000000 + p2)
                    if po is not None:
                        try:
                            txt = data[po:po + ln].decode("utf-8")
                            if txt.isprintable():
                                dec = "CFSTR %r" % txt
                        except UnicodeDecodeError:
                            pass
        if dec:
            return "  ; %s -> %s" % (dec, hex(t))
        # raw cstring?
        po2 = m.vm_to_off(t)
        if po2 is not None:
            end = data.find(b"\x00", po2, po2 + 120)
            if end > po2:
                try:
                    txt = data[po2:end].decode("utf-8")
                    if txt.isprintable() and len(txt) > 2:
                        return "  ; STR %r -> %s" % (txt, hex(t))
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


# --- [C] trampoline frame setup ---------------------------------------------
window(0x100340D54, 0x100341050,
       "[C] trampoline _mbdz5ztWyQD 0x100340d54..0x100341050 (frame stores):",
       marks=(0x100340D54,))

# --- [D] worker inner-obj setup ---------------------------------------------
window(0x100286B80, 0x100286C70,
       "[D] worker 0x100286b80..0x100286c70 (inner-obj setup):",
       marks=(0x100286BF0, 0x100286C48, 0x100286D44))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate141-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
