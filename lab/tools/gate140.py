"""gate140 -- signActRequest producer + worker verify-data origin.

gate139 found CFString structs (fixup-encoded):
  FairPlaySignature struct = 0x1003f5348
  RKSignature       struct = 0x1003f5548
  signActRequest    struct = 0x1003f5828
Code reaches kMA globals at 0x1003d1xxx which hold (encoded) struct VAs.

Sections:
  [A] scan __DATA qwords: value low32 == struct low32 -> kMA global cells
      for each of the 3 structs (also scan for raw 0x100000000|low32)
  [B] code xrefs (adrp+add / adrp+ldr) to each found global cell VA
  [C] window the signActRequest global's producer fn (first xref) head
      0x200 bytes -- identify: SecKeyCreateSignature? HMAC? random? copy?
  [D] worker verify-data origin: find `str ..., [xN, #0x38]` stores in
      FSM/continuation region 0x1001ef000..0x1001f2000 (what fills
      frame+0x38 before worker reads it at 0x100286d44)

Evidence: lab/logs/gate140-out.txt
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


STRUCTS = {
    0x1003F5348: "FairPlaySignature",
    0x1003F5548: "RKSignature",
    0x1003F5828: "signActRequest",
}

# --- [A] kMA global cells --------------------------------------------------
L.append("[A] kMA global cells holding struct ptrs:")
cells = {}  # struct_va -> [cell_va]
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
        for sva in STRUCTS:
            if low == (sva & 0xFFFFFFFF) and v != sva:
                # encoded ptr (high bits set) -> candidate cell
                # sanity: require v in plausible fixup range
                if 0x100000000 <= (v & 0xFFFFFFFFFFFF) <= 0x100400000 or \
                        (v >> 40) in (0x10, 0x11, 0xC0, 0xC1):
                    cells.setdefault(sva, []).append(va0 + off)
                    L.append("   cell %s v=%s struct=%s(%s) seg=%s | %s" % (
                        hex(va0 + off), hex(v), hex(sva), STRUCTS[sva], nm,
                        name_at(va0 + off)))
            elif low == (sva & 0xFFFFFFFF) and v == sva:
                cells.setdefault(sva, []).append(va0 + off)
                L.append("   cell %s v=RAW struct=%s(%s) seg=%s | %s" % (
                    hex(va0 + off), hex(sva), STRUCTS[sva], nm,
                    name_at(va0 + off)))

# --- [B] code xrefs to cells ------------------------------------------------
L.append("")
L.append("[B] code xrefs to cell VAs:")
want = {c for lst in cells.values() for c in lst}
cell_sites = {c: [] for c in want}
if want:
    va_all = 0x100000000
    o_all = m.vm_to_off(va_all)
    blob_all = data[o_all:o_all + 0x3D0000]
    adrp: dict = dict()
    for ins in md.disasm(blob_all, va_all):
        ops = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            t = adrp[ops[1]] + int(ops[2][1:], 16)
            adrp[ops[0]] = t
            if t in want:
                cell_sites[t].append(("add", ins.address))
        elif ins.mnemonic == "ldr" and "[" in ins.op_str and ops[0] in adrp:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q.strip() for q in inner.split(",")]
            if parts[0] in adrp and len(parts) >= 2 and parts[1].startswith("#"):
                t = adrp[parts[0]] + int(parts[1].lstrip("#"), 0)
                if t in want:
                    cell_sites[t].append(("ldr", ins.address))
for c in sorted(want):
    label = "?"
    for sva, lst in cells.items():
        if c in lst:
            label = STRUCTS[sva]
    L.append("   cell %s (%s): %d xrefs" % (hex(c), label, len(cell_sites[c])))
    for kind, a in cell_sites[c][:20]:
        L.append("     %s %s | %s" % (kind, hex(a), name_at(a)))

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
        fo = m.vm_to_off(t)
        if fo is not None and fo + 32 <= len(data):
            _isa, _fl, ptr, ln = struct.unpack_from("<QQQQ", data, fo)
            p2 = ptr & 0xFFFFFFFF
            if 0x100000 <= p2 < 0x400000 and 0 < ln < 300:
                po = m.vm_to_off(0x100000000 + p2)
                if po is None:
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


# --- [C] signActRequest producer -------------------------------------------
sa_cells = cells.get(0x1003F5828, [])
sa_sites = [a for _, a in cell_sites.get(sa_cells[0], [])] if sa_cells else []
if sa_sites:
    first = min(sa_sites)
    # walk back to function start (pacibsp search, k=0 inclusive)
    fn = first
    insns = list(disasm_list(max(0x100000000, first - 0x800), first + 4))
    for i, ins in enumerate(insns):
        if ins.address <= first and ins.mnemonic == "pacibsp":
            fn = ins.address
    window(fn, fn + 0x280,
           "[C] signActRequest cell first xref %s -> fn %s:" % (
               hex(first), hex(fn)))
else:
    L.append("")
    L.append("[C] no signActRequest cell xrefs found")

# --- [D] frame+0x38 stores in FSM/continuation region -----------------------
L.append("")
L.append("[D] str -> [xN,#0x38] stores in 0x1001ef000..0x1001f2000:")
for ins in disasm_list(0x1001EF000, 0x1001F2000):
    if ins.mnemonic in ("str", "stp", "stur") and "#0x38]" in ins.op_str:
        L.append("    %s: %s %s | %s" % (
            hex(ins.address), ins.mnemonic, ins.op_str, name_at(ins.address)))

# also scan the broader worker-prep region 0x10026c000..0x100287000
L.append("")
L.append("[D2] str -> [xN,#0x38] stores in 0x10026c000..0x100287000:")
cnt = 0
for ins in disasm_list(0x10026C000, 0x100287000):
    if ins.mnemonic in ("str", "stp", "stur") and "#0x38]" in ins.op_str:
        L.append("    %s: %s %s | %s" % (
            hex(ins.address), ins.mnemonic, ins.op_str, name_at(ins.address)))
        cnt += 1
        if cnt > 40:
            L.append("    ... truncated")
            break

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate140-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
