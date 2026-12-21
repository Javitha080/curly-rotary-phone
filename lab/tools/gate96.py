"""gate96 -- find the exit from the dispatcher cluster to the crypto chain.

1. bl-census over dispatcher regions:
   siteC 0x1001a7e88..0x1001a8400, fn2868ac 0x1002868ac..0x100289000,
   fn2d3f 0x1002d3f00..0x1002d4500, fn2aa7 0x1002aa700..0x1002aab00,
   FSM/preFSM 0x1001ef500..0x1001f0600
   -> tag targets in CHAIN / 0x10034xxx / dylib stubs (stub_got).
2. reverse: every bl in __TEXT whose target is a CHAIN fn
   (0x10034a1d0, 0x100348644, 0x1003446dc, 0x10034841c, 0x100344e6c,
   0x1003413b8, 0x100340d54, 0x100344da0, 0x1003486d4, 0x100342314,
   0x100342038) -> caller VA + enclosing fn head.
3. paciza census in the dispatcher regions: adrp/add/paciza/mov sequences
   materializing pointers -> tag CHAIN targets.

Evidence: lab/logs/gate96-out.txt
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

CHAIN = {0x100344E6C: "CMS-entry", 0x10034A1D0: "verify-upper",
         0x1003469C4: "verify-mid", 0x100346D5C: "verify-mid2",
         0x100348644: "hash-picker", 0x1003446DC: "digest+DER",
         0x10034841C: "wrapper", 0x1003486D4: "hash-picker2",
         0x100344DA0: "digest-inner", 0x100342314: "ccec-helper",
         0x100342038: "rsa-helper", 0x100343DD4: "callback-reg",
         0x1003413B8: "ingest-twin", 0x100340D54: "trampoline",
         0x100348168: "keyparse", 0x100346014: "oid-memcmp"}


def stub_got(tva: int) -> str | None:
    try:
        regs: dict[str, int] = {}
        for k in range(4):
            va = tva + 4 * k
            o = m.vm_to_off(va)
            if o is None:
                return None
            ins = next(iter(md.disasm(data[o:o + 4], va)), None)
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


def enclosing(va: int) -> int:
    """walk back to nearest pacibsp/paciasp."""
    p = va
    for _ in range(0x4000):
        o = m.vm_to_off(p)
        if o is None:
            break
        w = struct.unpack_from("<I", data, o)[0]
        if w in (0xD503233F, 0xD503237F):
            return p
        p -= 4
    return 0


def walk_bl(start: int, end: int) -> list[tuple[int, int]]:
    out = []
    va = start
    while va < end:
        o = m.vm_to_off(va)
        if o is None:
            va += 4
            continue
        w = struct.unpack_from("<I", data, o)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x3FFFFFF
            if imm & 0x2000000:
                imm -= 0x4000000
            out.append((va, va + imm * 4))
        va += 4
    return out


# ---- (1) bl-census in dispatcher regions ----
REGIONS = [
    ("siteC", 0x1001A7E88, 0x1001A8400),
    ("fn2868ac", 0x1002868AC, 0x100289000),
    ("fn2d3f", 0x1002D3F00, 0x1002D4500),
    ("fn2aa7", 0x1002AA700, 0x1002AAB00),
    ("FSM", 0x1001EF500, 0x1001F0600),
]
L.append("[1] bl-census in dispatcher regions (non-stack_chk only):")
for name, lo, hi in REGIONS:
    rows = []
    for va, t in walk_bl(lo, hi):
        nm = stub_got(t)
        tag = CHAIN.get(t, "")
        if nm == "___stack_chk_fail":
            continue
        if t in CHAIN:
            tag = "CHAIN:" + tag
        elif 0x100340000 <= t < 0x100350000:
            tag = "0x10034xxx"
        rows.append(f"    {hex(va)} -> {hex(t)} "
                    f"{nm or ''} {tag}".rstrip())
    L.append(f"  [{name}] {len(rows)} non-canary bls")
    L.extend(rows)

# ---- (2) reverse: direct bl callers of CHAIN fns ----
L.append("[2] direct bl callers of CHAIN fns:")
TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]
rev: dict[int, list[int]] = {c: [] for c in CHAIN}
va = TSTART
while va < TEND:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    w = struct.unpack_from("<I", data, o)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000:
            imm -= 0x4000000
        t = va + imm * 4
        if t in rev:
            rev[t].append(va)
    va += 4
for c, sites in rev.items():
    L.append(f"  {hex(c)} {CHAIN[c]}: {len(sites)} bls")
    for s in sites:
        L.append(f"      from {hex(s)} encfn {hex(enclosing(s))}")

# ---- (3) paciza census in dispatcher regions ----
L.append("[3] paciza materialization in dispatcher regions:")
for name, lo, hi in REGIONS:
    va = lo
    adrp: dict[str, int] = {}
    while va < hi:
        o = m.vm_to_off(va)
        if o is None:
            va += 4
            continue
        ins = next(iter(md.disasm(data[o:o + 4], va)), None)
        if ins is None:
            va += 4
            continue
        ops = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
        elif ins.mnemonic == "paciza" and ops and ops[0] in adrp:
            t = adrp[ops[0]]
            tag = CHAIN.get(t, "")
            where = ("CHAIN:" + tag if t in CHAIN else
                     "0x10034xxx" if 0x100340000 <= t < 0x100350000 else
                     "0x1002xxxx" if 0x100200000 <= t < 0x100300000 else
                     "0x1001xxxx" if 0x100100000 <= t < 0x100200000 else "other")
            L.append(f"  [{name}] {hex(va)} paciza {ops[0]} = {hex(t)} [{where}]")
        va += 4

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate96-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:300])
