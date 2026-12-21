"""gate103 -- mega-fn 0x100200e74 bl census + bounds + callers;
0x10026b000..0x10026d000 region bl census + bounds.

(a) scan 0x100200e74..0x10020c000 for bl -> targets + stub names + encfn
(b) find next pacibsp/paciasp after 0x100200e74 (fn end)
(c) reverse-bl: who calls 0x100200e74 (and 0x100209eb0 is slot target)
(d) scan 0x10026b000..0x10026d800 for bl + bounds of that region
(e) reverse-bl callers of the -42916/-42901 region fns

Evidence: lab/logs/gate103-out.txt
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
    p = va
    for _ in range(0x8000):
        o = m.vm_to_off(p)
        if o is None:
            break
        w = struct.unpack_from("<I", data, o)[0]
        if w in (0xD503233F, 0xD503237F):
            return p
        p -= 4
    return 0


def bl_scan(lo: int, hi: int, tag: str) -> list[tuple[int, int]]:
    out: list[tuple[int, int]] = []
    va = lo
    while va < hi:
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


# (a) mega-fn bl census
L.append("[a] mega-fn 0x100200e74 bl census (0x100200e74..0x10020c000):")
mega = bl_scan(0x100200E74, 0x10020C000, "mega")
tgts: dict[int, list[int]] = {}
for s, t in mega:
    tgts.setdefault(t, []).append(s)
L.append(f"    {len(mega)} bls, {len(tgts)} distinct targets")
for t in sorted(tgts):
    nm = stub_got(t)
    sites = tgts[t]
    L.append(f"    -> {hex(t)} {nm or ''} "
             f"({len(sites)} sites, first {hex(sites[0])})")

# (b) fn end: next pacibsp/paciasp forward
L.append("[b] mega-fn bounds:")
va = 0x100200E74 + 4
end = 0
while va < 0x100230000:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    w = struct.unpack_from("<I", data, o)[0]
    if w in (0xD503233F, 0xD503237F):
        end = va
        break
    va += 4
L.append(f"    start 0x100200e74, next entry {hex(end)} "
         f"size {hex(end-0x100200e74) if end else '?'}")

# (c) reverse callers of mega-fn
L.append("[c] bl callers of 0x100200e74:")
allbl = bl_scan(TSTART, TEND, "all")
for s, t in allbl:
    if t == 0x100200E74:
        L.append(f"    from {hex(s)} encfn {hex(enclosing(s))}")

# (d) 0x10026b000..0x10026d800 census
L.append("[d] region 0x10026b000..0x10026d800 bl census:")
reg = bl_scan(0x10026B000, 0x10026D800, "reg")
tgts2: dict[int, list[int]] = {}
for s, t in reg:
    tgts2.setdefault(t, []).append(s)
L.append(f"    {len(reg)} bls, {len(tgts2)} distinct targets")
for t in sorted(tgts2):
    nm = stub_got(t)
    sites = tgts2[t]
    L.append(f"    -> {hex(t)} {nm or ''} "
             f"({len(sites)} sites, first {hex(sites[0])})")

# (e) bounds of region around 0x10026bb84/0x10026cc48
L.append("[e] enclosing (0x8000 scan) of status sites:")
for s in (0x10026BB84, 0x10026CC48, 0x10026C9E4, 0x1002052F8, 0x1002D0F04):
    L.append(f"    {hex(s)} -> {hex(enclosing(s))}")

# (f) does mega-fn or 0x10026 region reach 0x1002eexxx / 0x10034xxx?
L.append("[f] targets inside 0x1002ed000..0x1002f0000 or 0x100340000+:")
for s, t in mega + reg:
    if 0x1002ED000 <= t < 0x1002F0000 or t >= 0x100340000:
        L.append(f"    {hex(s)} -> {hex(t)} {stub_got(t) or ''}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate103-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:300])
