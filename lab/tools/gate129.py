"""gate129 -- find real status producers + session object layout + FSM head.

gate128: NO movn 0xa7af etc. in FSM/island/mega -> status produced elsewhere
(likely `mov wN,#0xffff5850` alias or different region). FSM head reads
[x0,#8] -> x12 (session), then session +0x10/+0x20/+0x28/+0x30/+0x38.

Sections:
  [A] whole-__TEXT_EXEC scan: movn wN,#imm (status imm16s) AND
      mov wN,#0xffffXXXX full-negative status words -> VA + name
  [B] generateSession full window 0x100328d08..0x100328f60 (session build)
  [C] FSM head window 0x1001ef8b8..0x1001efb60 (frame->session->fields)
  [D] session-region field writers: str/stp [xN,#0x10/0x20/0x28/0x30/0x38]
      non-stack in 0x100320000..0x100330000

Evidence: lab/logs/gate129-out.txt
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


STATUS_WORDS = {
    0xFFFF5850: -42928,
    0xFFFF586B: -42901,
    0xFFFF5BE9: -42023,
    0xFFFF585C: -42916,
    0xFFFF586C: -42900,
    0xFFFF5844: -42940,
}
STATUS_IMM16 = {0xA7AF, 0xA795, 0xA794, 0xA7A3, 0xA793, 0xA79B, 0xA426}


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


# --- [A] status producers ----------------------------------------------------
L.append("[A] status producers whole-__TEXT_EXEC:")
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
        va = va0 + off
        # MOVN wN, #imm16: 0x12800000 | (imm16<<5) | Rd   (32-bit sf=0)
        if (w & 0xFFE00000) == 0x12800000:
            imm16 = (w >> 5) & 0xFFFF
            if imm16 in STATUS_IMM16:
                val = (~imm16) & 0xFFFFFFFF
                if val in STATUS_WORDS:
                    L.append("   %s movn %s = %d | %s" % (
                        hex(va), hex(w), STATUS_WORDS[val], name_at(va)))
                    continue
                L.append("   %s movn imm16=%s val=%s (not in map) | %s" % (
                    hex(va), hex(imm16), hex(val), name_at(va)))
        # MOV wN, #imm16r: 0x12800000-family via alias ORR/MOVK patterns:
        # capstone prints mov wN,#0xffffXXXX when MOVN alias; raw encoding above.
        # Also check MOVZ/MOVK building the word:
        if (w & 0xFFE0001F) == 0x52800000:   # MOVZ wN, #imm16, lsl #0
            imm16 = (w >> 5) & 0xFFFF
            if imm16 in (0x5850, 0x586B, 0x5BE9, 0x585C, 0x586C, 0x5844):
                L.append("   %s movz w, #%s | %s" % (hex(va), hex(imm16),
                                                     name_at(va)))
        if (w & 0xFFE0001F) == 0x52A00000:   # MOVZ wN, #imm16, lsl #16
            imm16 = (w >> 5) & 0xFFFF
            if imm16 == 0xFFFF:
                L.append("   %s movz w, #0xffff lsl16 | %s" % (
                    hex(va), name_at(va)))

# --- window helper -----------------------------------------------------------
def window(va: int, end: int, label: str) -> list[str]:
    out = ["[%s] %s..%s:" % (label, hex(va), hex(end))]
    adrp: dict[str, int] = {}
    for ins in disasm_list(va, end):
        ops = [x.strip() for x in ins.op_str.split(",")]
        note = ""
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
        elif ins.mnemonic in ("ldr", "ldp", "ldrb", "ldrh", "ldur") \
                and "[" in ins.op_str:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q.strip() for q in inner.split(",")]
            base = parts[0]
            imm = ""
            if len(parts) >= 2 and parts[1].startswith("#"):
                imm = parts[1]
            note = "  ; [%s%s]" % (base, imm)
            if base not in ("sp", "x29"):
                note += " OBJ"
        elif ins.mnemonic in ("str", "stp", "strb", "strh", "stur") \
                and "[" in ins.op_str:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q.strip() for q in inner.split(",")]
            base = parts[0]
            imm = ""
            if len(parts) >= 2 and parts[1].startswith("#"):
                imm = parts[1]
            note = "  ; STORE [%s%s]" % (base, imm)
            if base not in ("sp", "x29"):
                note += " OBJ"
        elif ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                nm = fixups_got.get(t)
                note = "  ; -> %s %s" % (hex(t), nm or name_at(t))
            except ValueError:
                pass
        elif ins.mnemonic == "blr":
            note = "  ; BLR"
        elif ins.mnemonic in ("b", "cbz", "cbnz", "tbz", "tbnz", "ret", "br",
                              "braa", "blraa"):
            note = "  ; flow"
        out.append("    %s: %s %s%s" % (hex(ins.address), ins.mnemonic,
                                        ins.op_str, note))
    out.append("")
    return out


# --- [B] generateSession -----------------------------------------------------
L += window(0x100328D08, 0x100328F60, "B generateSession head")

# --- [C] FSM head ------------------------------------------------------------
L += window(0x1001EF8B8, 0x1001EFB60, "C FSM head")

# --- [D] session-region field writers ---------------------------------------
L.append("[D] session-region field writers (0x100320000..0x100330000):")
WANT = {0x10, 0x18, 0x20, 0x28, 0x30, 0x38, 0x40, 0x58}
for ins in disasm_list(0x100320000, 0x100330000):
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
            L.append("   %s %s %s | %s" % (
                hex(ins.address), ins.mnemonic, ins.op_str,
                name_at(ins.address)))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate129-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
