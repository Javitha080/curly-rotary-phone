"""gate110 -- (a) non-blank VA->name for verify-chain targets,
(b) code xrefs to session-key CFString constants:
    kMAServerSessionKey 0x1003d1b78, kMASessionSignatureKey 0x1003d1bd0,
    kMASessionSignaturePublicKey 0x1003d1bc8, kMASessionKeyResponse 0x1003d1b90,
    kMASessionOverrideURL 0x1003d1730, kMASessionIngestBody 0x1003d1bd8,
    kMASessionSUInfo 0x1003d1b98
    -> adrp+add / adrp+ldr pairing in __TEXT; nearest named symbol.

Evidence: lab/logs/gate110-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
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

# symbols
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
    # exact non-blank preferred, else nearest <=
    exact = [n for d, n in syms if d == va and n]
    if exact:
        return exact[0]
    best = ("", 0)
    for d, n in syms:
        if d <= va and n:
            best = (n, d)
        elif d > va:
            break
    if best[0]:
        return f"{best[0]}+{hex(va - best[1])}"
    return "?"


TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]

# (a)
L.append("[a] VA -> name:")
for va in (0x10034A1D0, 0x1003469C4, 0x100346D5C, 0x10034710C, 0x1003476DC,
           0x100342E34, 0x100342F74, 0x1003430AC, 0x100329CC4, 0x100328D08,
           0x1002D9D30, 0x1002ED908, 0x1002EDA4C, 0x1002EDFC0, 0x1002EE660,
           0x1002FCE30, 0x1002E6144, 0x100324014, 0x100325068, 0x100344DDC,
           0x1000045D0, 0x10034F640, 0x10034F660, 0x1003515A0, 0x100351740):
    L.append(f"    {hex(va)} = {name_at(va)}")

# (b) xrefs: scan for adrp+add or adrp+ldr materializing each key VA
KEYS = {
    0x1003D1B78: "kMAServerSessionKey",
    0x1003D1BD0: "kMASessionSignatureKey",
    0x1003D1BC8: "kMASessionSignaturePublicKey",
    0x1003D1B90: "kMASessionKeyResponse",
    0x1003D1B88: "kMASessionKeyRequest",
    0x1003D1730: "kMASessionOverrideURL",
    0x1003D1BD8: "kMASessionIngestBody",
    0x1003D1B98: "kMASessionSUInfo",
}
L.append("[b] code xrefs (adrp+add / adrp+ldr):")
va = TSTART
adrp: dict[str, int] = {}
pending: dict[str, tuple[int, int]] = {}  # reg -> (adrp_va, page)
while va < TEND:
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
        pending.pop(ops[0], None)
    elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
            and ops[0] in adrp and ops[1] in adrp:
        tgt = adrp[ops[1]] + int(ops[2][1:], 16)
        if tgt in KEYS:
            L.append(f"    {hex(va)}: add {ops[0]} -> {hex(tgt)} "
                     f"{KEYS[tgt]}   [{name_at(va)}]")
        adrp[ops[0]] = tgt
    elif ins.mnemonic == "ldr" and "[" in ins.op_str and ops[0] in adrp:
        inner = ins.op_str.split("[")[1].split("]")[0]
        parts = [p2.strip() for p2 in inner.split(",")]
        if parts[0] in adrp:
            base = adrp[parts[0]]
            if len(parts) == 2 and parts[1].startswith("#0x"):
                base += int(parts[1].lstrip("#"), 16)
            if base in KEYS:
                L.append(f"    {hex(va)}: ldr {ops[0]} -> [{hex(base)}] "
                         f"{KEYS[base]}   [{name_at(va)}]")
    elif ins.mnemonic in ("ret", "retab", "brk"):
        adrp.clear()
    va += 4

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate110-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:240])
