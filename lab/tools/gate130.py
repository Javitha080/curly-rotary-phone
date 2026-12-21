"""gate130 -- ingest/validate continuations + crypto-constant presence scan.

Model now: keygen builds session struct (fields +0x8/+0x10/+0x18 null-checked
in FSM head; +0 = PAC-signed fn ptr, braa div 0xf8af). Validate reads it;
ingest (_xtiKg) latches first serverKP. Questions:
  (a) does ingest WRITE session-struct fields (latch location)?
  (b) does the island do inline P-256/SHA math (KP parse + verify inline)?

Sections:
  [A] window 0x1001efc00..0x1001efe74 (ingest continuation 0x1001efcc4)
  [B] window 0x1001efe74..0x1001f0010 (validate continuation 0x1001efe74)
  [C] crypto constant scan: P-256 p/n/Gx/b, SHA-256/SHA-1 IVs, HMAC ipad,
      in island 0x1001ef8b8..0x10020c000 + whole binary (first-hit map)
  [D] island non-stack stores to +0x8/+0x10/+0x18/+0x20/+0x28 (session
      struct writer candidates)

Evidence: lab/logs/gate130-out.txt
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
            imm = parts[1] if len(parts) >= 2 else ""
            note = "  ; LOAD [%s%s]%s" % (base, imm,
                                         " OBJ" if base not in ("sp", "x29")
                                         else "")
        elif ins.mnemonic in ("str", "stp", "stur", "strb", "strh") \
                and "[" in ins.op_str:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q.strip() for q in inner.split(",")]
            base = parts[0]
            imm = parts[1] if len(parts) >= 2 else ""
            note = "  ; STORE [%s%s]%s" % (base, imm,
                                          " OBJ" if base not in ("sp", "x29")
                                          else "")
            if base not in ("sp", "x29") and imm in (
                    "#8", "#0x10", "#0x18", "#0x20", "#0x28"):
                note += " <== SESS?"
        elif ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                nm = fixups_got.get(t)
                note = "  ; -> %s %s" % (hex(t), nm or name_at(t))
            except ValueError:
                pass
        elif ins.mnemonic in ("blr", "braa", "blraa", "br"):
            note = "  ; IND"
        elif ins.mnemonic in ("b", "cbz", "cbnz", "tbz", "tbnz", "ret",
                              "retab", "b.eq", "b.ne", "b.lo", "b.hi"):
            note = "  ; flow"
        out.append("    %s: %s %s%s" % (hex(ins.address), ins.mnemonic,
                                        ins.op_str, note))
    out.append("")
    return out


# --- [A] [B] continuations ---------------------------------------------------
L += window(0x1001EFC00, 0x1001EFE74, "A ingest continuation")
L += window(0x1001EFE74, 0x1001F0010, "B validate continuation")

# --- [C] crypto constants ----------------------------------------------------
CONSTS = {
    "P256_p": bytes.fromhex(
        "FFFFFFFF00000001000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFF"),
    "P256_n": bytes.fromhex(
        "FFFFFFFF00000000FFFFFFFFFFFFFFFFBCE6FAADA7179E84F3B9CAC2FC632551"),
    "P256_Gx": bytes.fromhex(
        "6B17D1F2E12C4247F8BCE6E563A440F277037D812DEB33A0F4A13945D898C296"),
    "P256_Gy": bytes.fromhex(
        "4FE342E2FE1A7F9B8EE7EB4A7C0F9E162BCE33576B315ECECBB6406837BF51F5"),
    "P256_b": bytes.fromhex(
        "5AC635D8AA3A93E7B3EBBD55769886BC651D06B0CC53B0F63BCE3C3E27D2604B"),
    "SHA256_IV": bytes.fromhex(
        "6A09E667BB67AE853C6EF372FE5A5415510E527FADE682D19D3A3F09CFF2B4D1"),
    "SHA1_IV": bytes.fromhex(
        "67452301EFCDAB8998BADCFE10325476C3D2E1F0"),
    "SHA512_IV": bytes.fromhex(
        "6A09E667F3BCC908BB67AE8584CAA73B3C6EF372FE5A5415510E527FADE682D1"),
    "MD5_IV": bytes.fromhex("0123456789ABCDEFFEDCBA9876543210"),
}
L.append("[C] crypto constant scan:")
# island first
isl_a, isl_b = 0x1001EF8B8, 0x10020C000
o_isl = m.vm_to_off(isl_a)
isl_blob = data[o_isl:o_isl + (isl_b - isl_a)]
for nm, pat in CONSTS.items():
    i = isl_blob.find(pat)
    if i >= 0:
        L.append("   ISLAND hit %s @ %s" % (nm, hex(isl_a + i)))
# also reversed-byte (LE) form
for nm, pat in CONSTS.items():
    i = isl_blob.find(pat[::-1])
    if i >= 0:
        L.append("   ISLAND LE-hit %s @ %s" % (nm, hex(isl_a + i)))
# whole binary (file offsets -> VA via vm_to_off inverse scan over segments)
whole_hits: dict[str, list[int]] = {k: [] for k in CONSTS}
for seg in m.segments:
    nm2 = seg.get("name") or ""
    if nm2 not in ("__TEXT", "__TEXT_EXEC", "__DATA_CONST", "__DATA",
                   "__AUTH_CONST", "__RODATA", "__const"):
        continue
    va0 = seg["vmaddr"]
    fsz = seg.get("filesize") or 0
    o0 = seg.get("fileoff") or 0
    blob = data[o0:o0 + fsz]
    for cname, pat in CONSTS.items():
        start = 0
        while True:
            i = blob.find(pat, start)
            if i < 0:
                break
            whole_hits[cname].append(va0 + i)
            start = i + 1
            if len(whole_hits[cname]) >= 8:
                break
for cname, hits in whole_hits.items():
    L.append("   %-10s %d hits: %s" % (
        cname, len(hits), ", ".join(hex(h) for h in hits[:8])))

# --- [D] island session-struct writers --------------------------------------
L.append("")
L.append("[D] island non-stack stores to +0x8/0x10/0x18/0x20/0x28:")
WANT = {8, 0x10, 0x18, 0x20, 0x28}
for ins in disasm_list(0x1001EF8B8, 0x10020C000):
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
    r"\gate130-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
