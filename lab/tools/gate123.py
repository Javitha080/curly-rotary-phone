"""gate123 -- whole-binary hunt for the +0x58 key-slot writer.

gate122: all DIRECT stp/str [xN,#0x58] pair-writers exonerated
  (copyAttestationDictionary / _validateSignerInfo / baseband ticket /
   _copyTokenForActivationLock). No setPublicKey-style selectors exist.

Remaining writer shapes:
  [1] computed address:  add xD, xS, #0x58  ->  str/ldp/blr through xD
      (gate120's literal-#0x58 scan MISSES these)
  [2] setter-index:      mov wN, #0x58  ->  bl helper
      (how handleSessionResponse stores serverKP at +0x38:
       mov x0,x19 / mov x1,x21 / mov w2,#0x38 / bl 0x10034f180)

Also:
  [A] name/stub resolution for helper VAs seen in gates 114/121/122
  [B] dispatch-table reverse lookup for _validateSignatureEC/RSA/FSM
      (auth ptr: target = (q & 0xFFFFFFFF) | 0x100000000)
  [C] raw bytes + cfstring decode at 0x10035358c (null-key path)

Evidence: lab/logs/gate123-out.txt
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


def stub_got(tva: int) -> str | None:
    try:
        regs: dict[str, int] = {}
        for k in range(4):
            o = m.vm_to_off(tva + 4 * k)
            if o is None:
                return None
            ins = next(iter(md.disasm(data[o:o + 4], tva + 4 * k)), None)
            if ins is None:
                return None
            ops = [x.strip() for x in ins.op_str.split(",")]
            if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                    and ops[0] in regs and ops[1] in regs:
                regs[ops[0]] = regs[ops[1]] + int(ops[2][1:], 16)
            elif ins.mnemonic == "ldr" and "[" in ins.op_str:
                base = ins.op_str.split("[")[1].split(",")[0].strip().rstrip("]")
                if base in regs:
                    g = regs[base]
                    if "#0x" in ins.op_str:
                        g += int(ins.op_str.split("#")[1].split("]")[0], 16)
                    nm = fixups_got.get(g)
                    if nm:
                        return nm
        return None
    except Exception:  # noqa: BLE001
        return None


def qword(va: int) -> int | None:
    o = m.vm_to_off(va)
    if o is None:
        return None
    return struct.unpack_from("<Q", data, o)[0]


def base_reg(op_str: str) -> str | None:
    if "[" not in op_str:
        return None
    inner = op_str.split("[")[1].split("]")[0]
    return inner.split(",")[0].strip()


STORE = {"str", "stp", "stur", "strb", "strh", "stxr", "stlxr"}
LOAD = {"ldr", "ldp", "ldur", "ldrb", "ldrh"}
WRITES_REG = STORE | LOAD | {
    "add", "adds", "sub", "subs", "mov", "movz", "movn", "movk", "and", "orr",
    "eor", "lsl", "lsr", "asr", "mul", "madd", "neg", "cneg", "csel", "cset",
    "uxtb", "uxth", "uxtw", "uxtx", "sxtb", "sxth", "sxtw", "sxtx", "rev",
    "rev16", "rev32", "rev64", "clz", "rbit", "udiv", "sdiv", "adc", "sbc",
}


def code_at(va: int, n: int) -> list:
    out = []
    cur = va
    for _ in range(n):
        o = m.vm_to_off(cur)
        if o is None:
            break
        ins = next(iter(md.disasm(data[o:o + 4], cur)), None)
        if ins is None:
            break
        out.append(ins)
        cur += 4
    return out


def fmt(ins) -> str:
    return "    %s: %s %s" % (hex(ins.address), ins.mnemonic, ins.op_str)


# --- [A] helper names -------------------------------------------------------
L.append("[A] helper VA name/stub resolution:")
helpers = [
    0x100340EA8,  # keygen bl (gate114)
    0x10034EBC0 - 0x54,  # 0x10034eb6c drm timer bl
    0x10034F07C,  # daemon+0x10 store helper (gate114)
    0x10034F180,  # setter with w2=0x38 (gate113)
    0x10034F414,  # msgSend-ish (gate121 E)
    0x100350A80,  # initWithBytes:length: (gate114)
    0x10033F7F4,  # _validateSignatureEC first bl
    0x10033F9B4,  # _validateSignatureEC repeated bl
    0x100352030,  # _validateSignatureEC tail bl
    0x10034EB6C,
]
for h in helpers:
    nm = stub_got(h)
    L.append("  %s  stub=%s  sym=%s" % (hex(h), nm, name_at(h)))

# --- whole-text scans -------------------------------------------------------
code_segs = []
for seg in m.segments:
    nm = seg.get("name") or ""
    if nm in ("__TEXT_EXEC", "__TEXT"):
        code_segs.append(seg)

hits_add: list[str] = []
hits_mov: list[str] = []
n_ins = 0
for seg in code_segs:
    va0 = seg["vmaddr"]
    sz = seg.get("vmsize") or 0
    cur = va0
    while cur < va0 + sz:
        o = m.vm_to_off(cur)
        if o is None:
            cur += 4
            continue
        chunk_va = cur
        chunk = data[o:o + min(0x8000, va0 + sz - cur)]
        insns = list(md.disasm(chunk, cur))
        n_ins += len(insns)
        idx_by_addr = {ins.address: i for i, ins in enumerate(insns)}
        for i, ins in enumerate(insns):
            ops = [x.strip() for x in ins.op_str.split(",")]
            # [1] computed-address: add xD, xS, #0x58
            if ins.mnemonic == "add" and len(ops) == 3 and ops[2] in ("#0x58", "#88") \
                    and ops[0] != "sp":
                dest = ops[0]
                kind = None
                detail = ""
                for j in range(i + 1, min(i + 7, len(insns))):
                    s = insns[j]
                    if s.mnemonic == "bl":
                        arguse = any((", " + dest) in (", " + s.op_str)
                                     or s.op_str.startswith(dest + ",")
                                     or (", " + dest + "]") in s.op_str
                                     or (", " + dest) in s.op_str
                                     for _ in [0])
                        # crude arg check: dest among x0-x7 in op_str tokens
                        toks = [t.strip() for t in s.op_str.split(",")]
                        if dest in toks[:8]:
                            kind = "BLARG"
                            detail = fmt(s)
                        else:
                            break
                    b = base_reg(s.op_str)
                    if b == dest:
                        kind = "STORE" if s.mnemonic in STORE else (
                            "READ" if s.mnemonic in LOAD else kind)
                        detail = fmt(s)
                        break
                    # dest redefined -> stop
                    first = s.op_str.split(",")[0].strip()
                    if first == dest and s.mnemonic not in STORE:
                        break
                if kind:
                    hits_add.append(
                        "%s  %s %s  -> %s  | enc=%s" % (
                            hex(ins.address), ins.mnemonic, ins.op_str,
                            kind + " " + detail, name_at(ins.address)))
            # [2] setter-index: mov wN, #0x58 ... bl
            if ins.mnemonic == "mov" and len(ops) == 2 and ops[1] in ("#0x58", "#88"):
                for j in range(i + 1, min(i + 9, len(insns))):
                    s = insns[j]
                    if s.mnemonic == "bl":
                        hits_mov.append(
                            "%s  %s %s  -> %s  | enc=%s" % (
                                hex(ins.address), ins.mnemonic, ins.op_str,
                                fmt(s), name_at(ins.address)))
                        break
                    if s.mnemonic in ("b", "ret", "br"):
                        break
        cur += 0x8000

L.append("")
L.append("[1] computed-address add #0x58 hits: %d (of %d insns)" % (
    len(hits_add), n_ins))
for h in hits_add[:60]:
    L.append("  " + h)
if len(hits_add) > 60:
    L.append("  ... %d more" % (len(hits_add) - 60))

L.append("")
L.append("[2] setter-index mov #0x58 + bl hits: %d" % len(hits_mov))
for h in hits_mov[:60]:
    L.append("  " + h)
if len(hits_mov) > 60:
    L.append("  ... %d more" % (len(hits_mov) - 60))

# --- [B] table reverse lookup ----------------------------------------------
targets = {
    0x100342314: "_validateSignatureEC",
    0x100342038: "_validateSignatureRSA",
    0x1001EF8B8: "FSM",
    0x100340D54: "_mbdz5ztWyQD",
    0x1003413B8: "_xtiKg",
    0x100344DDC: "_validateSignerInfo",
}
L.append("")
L.append("[B] table/const reverse lookup (auth low32 | full):")
found_any = False
for seg in m.segments:
    nm = seg.get("name") or ""
    if nm not in ("__DATA_CONST", "__DATA", "__TEXT", "__AUTH_CONST"):
        continue
    va0 = seg["vmaddr"]
    fsz = seg.get("filesize") or 0
    o0 = seg.get("fileoff") or 0
    blob = data[o0:o0 + fsz]
    for off in range(0, len(blob) - 7, 8):
        q = struct.unpack_from("<Q", blob, off)[0]
        low = q & 0xFFFFFFFF
        for t, tn in targets.items():
            if low == (t & 0xFFFFFFFF) and low != 0:
                # filter noise: require plausible auth encoding or exact
                if q == t or (q >> 48) in (0, 0xFFFF) or ((q >> 32) & 0xFFFF) != 0:
                    L.append("  %s [%s] q=%s -> %s" % (
                        hex(va0 + off), nm, hex(q), tn))
                    found_any = True
if not found_any:
    L.append("  (no matches)")

# --- [C] null-key string ----------------------------------------------------
L.append("")
L.append("[C] 0x10035358c raw + cfstring:")
o = m.vm_to_off(0x10035358C)
if o is not None:
    raw = data[o:o + 48]
    L.append("  raw: " + raw.hex())
    try:
        L.append("  cstr: %r" % raw.split(b"\x00")[0].decode("utf-8", "replace"))
    except Exception:  # noqa: BLE001
        pass
try:
    s = fixups.cfstring_at(0x10035358C)
    L.append("  cfstring_at: %r" % (s,))
except Exception as e:  # noqa: BLE001
    L.append("  cfstring_at failed: %s" % e)

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate123-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
