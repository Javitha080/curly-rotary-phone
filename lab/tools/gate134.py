"""gate134 -- session-field writers + site-C cluster + FSM entry ABI.

gate130 [D]: island stores to +8..+0x28 = only 5 (OLLLVM state dwords).
gate129 [D]: session region writers = objc out-params (noise) + 3x
             `str w0,[x8,#0x18]` at block+0x8c (status out-store).
gate133: chain has NO crypto imports; gate132: worker 0 bls, targets island.

THE H1/H2 QUESTION reduces to: which object do island +0x40/+0x58 reads see,
and who WRITES those fields -- ingest (attacker-fed serverKP latch) or
keygen (device material)?

Sections:
  [A] store scan 0x1001a0000..0x1002b0000 + 0x100340000..0x100343000 for
      str/stp to non-stack base with imm in {0x38..0x70} -> writer list
  [B] window 0x1001a7a80..0x1001a7f10 (SecKeyCreateSignature cluster @
      0x1001a7b20 + site C @ 0x1001a7e88)
  [C] pacibsp bounds around 0x1001a7b20 and 0x1001a7e88 (same fn?)
  [D] table diversity census: slots with div 0xf5d9 / 0xf8af -> targets
  [E] FSM head 0x1001ef8b8 first 0xc0 bytes annotated (x0=0x98 ABI?)

Evidence: lab/logs/gate134-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys
from collections import Counter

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
TABLE = 0x1003E3FB0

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


WANT = {0x38, 0x40, 0x48, 0x50, 0x58, 0x60, 0x68, 0x70}

# --- [A] store scan ----------------------------------------------------------
L.append("[A] non-stack stores to +0x38..+0x70 in chain regions:")
for ra, rb, tag in ((0x1001A0000, 0x1002B0000, "chain"),
                    (0x100340000, 0x100343000, "tramp/crypto")):
    for ins in disasm_list(ra, rb):
        if ins.mnemonic not in ("str", "stp", "stur", "strb", "strh"):
            continue
        if "[" not in ins.op_str:
            continue
        inner = ins.op_str.split("[")[1].split("]")[0]
        parts = [q.strip() for q in inner.split(",")]
        base = parts[0]
        if base in ("sp", "x29"):
            continue
        if len(parts) >= 2 and parts[1].startswith("#"):
            try:
                imm = int(parts[1].lstrip("#"), 0)
            except ValueError:
                continue
            if imm in WANT:
                L.append("   [%s] %s %s %s | %s" % (
                    tag, hex(ins.address), ins.mnemonic, ins.op_str,
                    name_at(ins.address)))

# --- [B] window --------------------------------------------------------------
L.append("")
L.append("[B] window 0x1001a7a80..0x1001a7f10:")
adrp: dict[str, int] = {}
for ins in disasm_list(0x1001A7A80, 0x1001A7F10):
    ops = [x.strip() for x in ins.op_str.split(",")]
    note = ""
    if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
        adrp[ops[0]] = int(ops[1][1:], 16)
    elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
            and ops[0] in adrp and ops[1] in adrp:
        adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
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
            nm = fixups_got.get(t) or name_at(t)
            note = "  ; -> %s %s" % (hex(t), nm)
        except ValueError:
            pass
    elif ins.mnemonic in ("blr", "braa", "blraa", "br"):
        note = "  ; IND"
    mark = ""
    if ins.address in (0x1001A7B20, 0x1001A7E88, 0x1001A8090):
        mark = " <== MARK"
    L.append("    %s: %s %s%s%s" % (hex(ins.address), ins.mnemonic,
                                    ins.op_str, note, mark))

# --- [C] bounds --------------------------------------------------------------
L.append("")
L.append("[C] function bounds:")


def bounds(va: int) -> tuple[int | None, int | None]:
    start = None
    for k in range(0, 8000):
        a = va - 4 * k
        o = m.vm_to_off(a)
        if o is None:
            continue
        ins = next(iter(md.disasm(data[o:o + 4], a)), None)
        if ins and ins.mnemonic == "pacibsp":
            start = a
            break
    end = None
    if start is not None:
        for k in range(1, 40000):
            a = start + 4 * k
            o = m.vm_to_off(a)
            if o is None:
                continue
            ins = next(iter(md.disasm(data[o:o + 4], a)), None)
            if ins and ins.mnemonic == "pacibsp":
                end = a
                break
    return start, end


for probe in (0x1001A7B20, 0x1001A7E88, 0x1001A8090):
    s, e = bounds(probe)
    L.append("   probe %s: start=%s end=%s size=%s | %s" % (
        hex(probe), hex(s) if s else "?", hex(e) if e else "?",
        hex(e - s) if (s and e) else "?", name_at(probe)))

# --- [D] table diversity census ---------------------------------------------
L.append("")
L.append("[D] table diversity census (div 0xf5d9 / 0xf8af):")
divs = Counter()
hits = {0xF5D9: [], 0xF8AF: []}
o_t = m.vm_to_off(TABLE)
for idx in range(0x9000):
    q = struct.unpack_from("<Q", data, o_t + idx * 8)[0]
    div = (q >> 32) & 0xFFFF
    divs[div] += 1
    if div in hits and (q & 0xFFFFFFFF):
        hits[div].append((idx, 0x100000000 + (q & 0xFFFFFFFF)))
for d, lst in hits.items():
    L.append("   div %s: %d slots" % (hex(d), len(lst)))
    for idx, tgt in lst[:24]:
        L.append("     idx %s -> %s | %s" % (hex(idx), hex(tgt), name_at(tgt)))

# --- [E] FSM head ------------------------------------------------------------
L.append("")
L.append("[E] FSM head 0x1001ef8b8..0x1001ef978:")
for ins in disasm_list(0x1001EF8B8, 0x1001EF978):
    ops = [x.strip() for x in ins.op_str.split(",")]
    note = ""
    if ins.mnemonic in ("ldr", "ldp", "ldrb", "ldrh") and "[" in ins.op_str:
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
    L.append("    %s: %s %s%s" % (hex(ins.address), ins.mnemonic,
                                  ins.op_str, note))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate134-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
