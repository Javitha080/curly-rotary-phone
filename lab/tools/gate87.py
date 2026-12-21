"""gate87 -- how is the ccec helper 0x100342314 reached?

Scan __TEXT for:
1. ANY branch (b / bcond / bl) landing inside 0x100342000..0x100342a00
   (helpers: rsa 0x100342038, ccec 0x100342314, ccec2 0x100342604,
    x962 0x10034279c) -- interior entry points allowed
2. adrp+add materializing an address in that range, then what happens
   (str -> table? br? blraa?) -- print 6-insn context

Evidence: lab/logs/gate87-out.txt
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

LO, HI = 0x100342000, 0x100342A00
TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]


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


def win(va: int, n: int) -> list[str]:
    rows = []
    for k in range(n):
        o = m.vm_to_off(va + 4 * k)
        if o is None:
            break
        ins = next(iter(md.disasm(data[o:o + 4], va + 4 * k)), None)
        if ins is None:
            rows.append(f"{hex(va+4*k)}: ???")
            continue
        note = ""
        if ins.mnemonic == "bl":
            tt = int(ins.op_str.lstrip("#"), 16)
            nm = stub_got(tt)
            note = f"  ; -> {nm}" if nm else f"  ; -> {hex(tt)}"
        rows.append(f"{hex(va+4*k)}: {ins.mnemonic} {ins.op_str}{note}")
    return rows


# (1) branch xrefs into range
va = TSTART
branch_hits = []
adrp_hits = []
while va < TEND:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    w = struct.unpack_from("<I", data, o)[0]
    kind = None
    tgt = None
    if (w & 0xFC000000) == 0x14000000:            # B
        imm = w & 0x3FFFFFF
        if imm & 0x2000000:
            imm -= 0x4000000
        kind, tgt = "b", va + imm * 4
    elif (w & 0xFC000000) == 0x94000000:          # BL
        imm = w & 0x3FFFFFF
        if imm & 0x2000000:
            imm -= 0x4000000
        kind, tgt = "bl", va + imm * 4
    elif (w & 0xFF000010) == 0x54000000:          # B.cond
        imm = (w >> 5) & 0x7FFFF
        if imm & 0x40000:
            imm -= 0x80000
        kind, tgt = "bcond", va + imm * 4
    if kind and tgt is not None and LO <= tgt < HI:
        branch_hits.append((kind, va, tgt))
    # adrp -> page of range
    if (w & 0x9F000000) == 0x90000000:
        rd = w & 0x1F
        immhi = (w >> 5) & 0x7FFFF
        immlo = (w >> 29) & 0x3
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= 1 << 21
        apage = (va & ~0xFFF) + (imm << 12)
        if apage == (0x100342000):
            adrp_hits.append(va)
    va += 4

L.append(f"[1] branches into {hex(LO)}..{hex(HI)}: {len(branch_hits)}")
for k, a, t in branch_hits[:60]:
    L.append(f"      {k} {hex(a)} -> {hex(t)}")

L.append(f"[2] adrp -> page 0x100342000: {len(adrp_hits)}")
for a in adrp_hits[:40]:
    L.append(f"      {hex(a)}")
    for r in win(a, 7):
        L.append("        " + r)

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate87-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    print(ln[:300])
