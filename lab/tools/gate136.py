"""gate136 -- sign-helper dispatch args + X-Apple-Signature storage path.

gate133: verify chain has NO direct crypto imports (pure ALU).
gate134: sign helper 0x1001a7ac8 (SecKeyCreateSignature) IS table target
         (div 0x3768, slot 0x1003e7f08); 12 movz x17,#0x3768 sites,
         ONE inside worker at 0x100286de8.
gate135: X-Apple-Signature read at copyIngestHeaders+0xf4 and
         createTunnel1SessionInfo block.243+0x200;
         X-Apple-Sig-Key read at handleSessionResponse+0x320 etc.

H1 vs H2 hinges on:
  (a) what key (x0) + data (x1) the worker passes to sign helper
  (b) whether the result is compared against provided ARS
  (c) whether X-Apple-Signature from handshake response reaches session

Sections:
  [A] window worker dispatch site 0x100286d80..0x100286e80 (div 0x3768)
  [B] window copyIngestHeaders 0x1002e3280..0x1002e3440 (X-Apple-Sig reads)
  [C] window handleSessionResponse+0x300..+0x380 (0x1003295c0..0x100329640)
  [D] window createTunnel1SessionInfo block.243 0x10032bf60..0x10032c220
      (both header reads at +0x200/+0x20c)
  [E] movn/mov sites materializing -42928 (0xa7af) in whole __text ->
      find the compare-before-error producer

Evidence: lab/logs/gate136-out.txt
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
        # cfstring decode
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


# --- [A] worker sign dispatch ------------------------------------------------
window(0x100286D40, 0x100286E60,
       "[A] worker div-0x3768 dispatch context (0x100286de8):",
       marks=(0x100286DE8,))

# --- [B] copyIngestHeaders ---------------------------------------------------
window(0x1002E3260, 0x1002E3460,
       "[B] copyIngestHeaders:withError: header reads (0x1002e33a8/b4):",
       marks=(0x1002E33A8, 0x1002E33B4))

# --- [C] handleSessionResponse ----------------------------------------------
window(0x1003295A0, 0x100329660,
       "[C] handleSessionResponse+0x300.. (X-Apple-Sig-Key 0x1003295e4):",
       marks=(0x1003295E4,))

# --- [D] createTunnel1SessionInfo block.243 ---------------------------------
window(0x10032BF40, 0x10032C220,
       "[D] createTunnel1SessionInfo block.243 header reads "
       "(0x10032c194/c1a0):",
       marks=(0x10032C194, 0x10032C1A0))

# --- [E] -42928 materialization sites ----------------------------------------
L.append("")
L.append("[E] sites materializing -42928 (movn #0xa7af / mov #-42928):")
va0 = 0x100000000
o_all = m.vm_to_off(va0)
blob_all = data[o_all:o_all + 0x3D0000]
# movn wN, #0xa7af => 0x12800000 | imm16<<5 | Rd  (32-bit movn)
# actually MOVN encoding: 0x12800000 for 32-bit, sf=0
# movn wd, #imm16 => 0x12800000 | (imm16 << 5) | Rd
pat32 = 0x12800000 | (0xA7AF << 5)
hits = []
for off in range(0, len(blob_all) - 3, 4):
    w = struct.unpack_from("<I", blob_all, off)[0]
    if w == pat32:
        hits.append(va0 + off)
L.append("   movn wN,#0xa7af: %d sites" % len(hits))
for s in hits[:30]:
    L.append("     %s | %s" % (hex(s), name_at(s)))
# also mov wN, #0xffff5850 (movz+movk combo) -- skip, too noisy
# also check 64-bit movn xN
pat64 = 0x92800000 | (0xA7AF << 5)
hits64 = []
for off in range(0, len(blob_all) - 3, 4):
    w = struct.unpack_from("<I", blob_all, off)[0]
    if w == pat64:
        hits64.append(va0 + off)
L.append("   movn xN,#0xa7af: %d sites" % len(hits64))
for s in hits64[:20]:
    L.append("     %s | %s" % (hex(s), name_at(s)))

# --- [E2] window around first -42928 site in chain region --------------------
if hits:
    # find one in the mega-fn / status region 0x1001f0000..0x100210000
    chain_hits = [s for s in hits if 0x1001F0000 <= s <= 0x100210000]
    if not chain_hits:
        chain_hits = hits[:3]
    for s in chain_hits[:2]:
        window(max(s - 0x80, 0x100000000), s + 0x40,
               "[E2] window around -42928 materialization %s:" % hex(s),
               marks=(s,))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate136-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
