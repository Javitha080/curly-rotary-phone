"""gate93 -- how is 0x100344e6c (CMS verify entry) reached?

1. adrp -> page 0x100344000 refs + context (look for add #0xe6c + paciza)
2. direct b/bcond xrefs into 0x100344e00..0x100344f00 from outside
3. dump head of 0x100344e6c (args: what are x0..x5?)
4. MOVZ diversifier scan on 0x100344e6c head (which modifier?) and any
   braa/blraa in the 0x1002d3f88/0x1002aa74c targets that could land here

Evidence: lab/disasm/cms_entry93.asm + lab/logs/gate93-out.txt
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

TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]
TARGET = 0x100344E6C
PAGE = 0x100344000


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
    adrp: dict[str, int] = {}
    for k in range(n):
        o = m.vm_to_off(va + 4 * k)
        if o is None:
            break
        ins = next(iter(md.disasm(data[o:o + 4], va + 4 * k)), None)
        if ins is None:
            rows.append(f"{hex(va+4*k)}: ???")
            continue
        note = ""
        ops = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp:
            note = f"  ; ptr {hex(adrp[ops[0]] + int(ops[2][1:], 16))}"
        elif ins.mnemonic == "bl":
            tt = int(ins.op_str.lstrip("#"), 16)
            nm = stub_got(tt)
            note = f"  ; -> {nm}" if nm else f"  ; -> {hex(tt)}"
        elif ins.mnemonic in ("braa", "blraa", "braaz", "blraaz", "br", "blr"):
            note = "  ; *** PAC ***"
        rows.append(f"{hex(va+4*k)}: {ins.mnemonic} {ins.op_str}{note}")
    return rows


# (1) adrp -> page of target
hits = []
va = TSTART
while va < TEND:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    w = struct.unpack_from("<I", data, o)[0]
    if (w & 0x9F000000) == 0x90000000:
        rd = w & 0x1F
        immhi = (w >> 5) & 0x7FFFF
        immlo = (w >> 29) & 0x3
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= 1 << 21
        apage = (va & ~0xFFF) + (imm << 12)
        if apage == PAGE:
            hits.append(va)
    va += 4
L.append(f"[1] adrp -> {hex(PAGE)}: {len(hits)} hits")
for h in hits[:30]:
    L.append(f"    {hex(h)}:")
    for r in win(h, 8):
        L.append("      " + r)

# (2) direct branches into 0x100344e00..0x100344f00 from OUTSIDE the fn
branches = []
va = TSTART
while va < TEND:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    w = struct.unpack_from("<I", data, o)[0]
    tgt = None
    kind = None
    if (w & 0xFC000000) == 0x14000000:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000:
            imm -= 0x4000000
        tgt, kind = va + imm * 4, "b"
    elif (w & 0xFC000000) == 0x94000000:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000:
            imm -= 0x4000000
        tgt, kind = va + imm * 4, "bl"
    elif (w & 0xFF000010) == 0x54000000:
        imm = (w >> 5) & 0x7FFFF
        if imm & 0x40000:
            imm -= 0x80000
        tgt, kind = va + imm * 4, "bcond"
    if tgt is not None and 0x100344E00 <= tgt < 0x100344F00 and not (
            0x100344E00 <= va < 0x100344F00):
        branches.append((kind, va, tgt))
    va += 4
L.append(f"[2] external direct branches into region: {len(branches)}")
for k, a, t in branches[:20]:
    L.append(f"    {k} {hex(a)} -> {hex(t)}")

# (3) dump head of target
asm = ["# cms entry 0x100344e6c"] + win(TARGET, 140)
L.append(f"[3] head rows: {len(asm)-1}")

# (4) movz diversifiers in first 0x200 bytes
divs = []
va = TARGET
for _ in range(128):
    o = m.vm_to_off(va)
    if o is None:
        break
    w = struct.unpack_from("<I", data, o)[0]
    if (w & 0xFF800000) == 0xD2800000:
        hw = (w >> 21) & 3
        if hw == 0:
            divs.append(f"{hex(va)} movz x{w & 0x1f}, #{hex((w >> 5) & 0xFFFF)}")
    va += 4
L.append(f"[4] movz in head: {divs}")

out1 = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\cms_entry93.asm")
out1.write_text("\n".join(asm), encoding="utf-8", errors="replace")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate93-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:400])
