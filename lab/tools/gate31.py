"""gate31 - which option keys have any reader in mobileactivationd 24B156?

Keys: Options, SkipActivationRandomnessCheck, UseEnhancedValidation,
UseFactoryCertificates, UseCommittedUIK.

(1) cfstring VAs for each key
(2) __DATA_CONST slots rebasing to those cfstrings
(3) __TEXT refs to those slots (adrp/add and adrp/ldr), with enclosing fn
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import fixups  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
KEYS = ["Options", "SkipActivationRandomnessCheck", "UseEnhancedValidation",
        "UseFactoryCertificates", "UseCommittedUIK", "ActivationRecord"]

m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True

cf_to_key = {}
for key in KEYS:
    hits = [(va, s) for va, s in fixups.find_cfstrings(key) if s == key]
    print(f"[*] {key}: cfstrings {[(hex(v)) for v, _ in hits]}")
    for va, s in hits:
        cf_to_key[va] = key

print("\n[*] slot scan in __DATA_CONST")
slot_to_key = {}
sec = [s for s in m.sections if s["seg"] == "__DATA_CONST" and s["name"] == "__const"][0]
base = sec["addr"]
for va in range(base, base + sec["size"] - 8, 8):
    try:
        kind, payload = fixups.slot(va)[:2]
    except Exception:
        continue
    if kind in ("rebase", "auth-rebase") and payload in cf_to_key:
        slot_to_key[va] = cf_to_key[payload]
for va, key in sorted(slot_to_key.items()):
    print(f"    {va:#x} -> {key}")

print("\n[*] __TEXT refs to key slots")
text = [s for s in m.segments if s["name"] == "__TEXT"][0]
t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
regs: dict[str, int] = {}
refs = 0
for ins in md.disasm(data[t_fo:t_fo + t_sz], t_va):
    ops = ins.op_str
    if ins.mnemonic == "adrp":
        try:
            regs[ops.split(",")[0].strip()] = int(ops.split(", ")[1].lstrip("#"), 16)
        except Exception:
            regs.pop(ops.split(",")[0].strip(), None)
    elif ins.mnemonic == "add":
        p = [x.strip() for x in ops.split(",")]
        if len(p) == 3 and p[1] in regs and p[2].startswith("#"):
            try:
                v = regs[p[1]] + int(p[2][1:], 16)
            except Exception:
                continue
            if v in slot_to_key:
                print(f"    {ins.address:#x}  add -> {v:#x}  ({slot_to_key[v]})")
                refs += 1
    elif ins.mnemonic == "ldr" and "[" in ops:
        try:
            rest = ops[ops.index(",") + 1:].strip()
            inner = rest[1:-1] if rest.startswith("[") else ""
            if ", #" in inner:
                b, i2 = inner.split(", #")
                imm = int(i2, 16) if i2.startswith("0x") else int(i2)
            else:
                b, imm = inner.strip().rstrip("]"), 0
            bv = regs.get(b.strip())
            if isinstance(bv, int) and bv + imm in slot_to_key:
                v = bv + imm
                print(f"    {ins.address:#x}  ldr  -> {v:#x}  ({slot_to_key[v]})")
                refs += 1
        except Exception:
            pass
print(f"[*] total refs: {refs}")
