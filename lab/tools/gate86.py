"""gate86 -- locate the jump-table slot(s) targeting the ccec verify helper
0x100342314, and find the dispatcher that computes them.

1. scan every auth slot in table 0x1003e3fb0 (1994 slots, gate76 method):
   target == 0x100342314 (or 0x100342038 rsa / 0x100342604) -> slot VA
2. direct `b`/`bcond` xrefs to 0x100342314
3. for each hit slot: who references that slot VA (adrp+add to it, or
   S-box index computation like gate74/82)
4. dump ccec-helper call-site context: does it receive pubkey from x0?

Evidence: lab/logs/gate86-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import fixups  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
m = M.MachO(str(BIN))
data = m.data
L: list[str] = []

TABLE = 0x1003E3FB0
WANT = {0x100342314: "ccec-helper", 0x100342038: "rsa-helper",
        0x100342604: "ccec-helper2", 0x10034279c: "x962-helper",
        0x1003446DC: "ccdigest-fn", 0x100344708: "ccdigest-fn2"}


def decode_slot(sv: int) -> tuple[str, int, int] | None:
    """return (fmt, target, diversity)"""
    o = m.vm_to_off(sv)
    if o is None:
        return None
    q = struct.unpack_from("<Q", data, o)[0]
    if q == 0:
        return None
    fmt = (q >> 48) & 0xFFFF
    tgt = (q & 0xFFFFFFFF) | 0x100000000
    div = (q >> 32) & 0xFFFF
    if fmt not in (0x1000, 0x1001, 0x1002, 0x1003, 0x1004):
        return None
    return fmt, tgt, div


# (1) full table scan
hits = []
for i in range(0x1000):
    sv = TABLE + i * 8
    d = decode_slot(sv)
    if d and d[1] in WANT:
        hits.append((i, sv, d))
L.append(f"[1] table slots -> wanted helpers: {len(hits)}")
for i, sv, (fmt, tgt, div) in hits:
    L.append(f"      idx={hex(i)} slot={hex(sv)} -> {WANT[tgt]} "
             f"fmt={hex(fmt)} div={hex(div)}")

# (2) direct branch xrefs in __TEXT
TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]
for tgt, nm in WANT.items():
    xs = []
    va = TSTART
    while va < TEND:
        o = m.vm_to_off(va)
        if o is None:
            va += 4
            continue
        w = struct.unpack_from("<I", data, o)[0]
        # unconditional B: 000101 imm26
        if (w & 0xFC000000) == 0x14000000:
            imm = w & 0x3FFFFFF
            if imm & 0x2000000:
                imm -= 0x4000000
            if va + imm * 4 == tgt:
                xs.append(("b", va))
        # B.cond: 01010100 imm19 0 cond
        elif (w & 0xFF000010) == 0x54000000:
            imm = (w >> 5) & 0x7FFFF
            if imm & 0x40000:
                imm -= 0x80000
            if va + imm * 4 == tgt:
                xs.append(("bcond", va))
        va += 4
    if xs:
        L.append(f"[2] {nm} {hex(tgt)}: direct branches {len(xs)}")
        for k, a in xs[:20]:
            L.append(f"      {k} {hex(a)}")

# (3) for hit slots: find adrp+add references to the slot VA (code loading
# the table entry address) -- scan adrp pages + add imm
for i, sv, (fmt, tgt, div) in hits:
    page = sv & ~0xFFF
    imm12 = sv & 0xFFF
    refs = []
    va = TSTART
    while va < TEND:
        o = m.vm_to_off(va)
        if o is None:
            va += 4
            continue
        w = struct.unpack_from("<I", data, o)[0]
        if (w & 0x9F000000) == 0x90000000:  # adrp
            rd = w & 0x1F
            immhi = (w >> 5) & 0x7FFFF
            immlo = (w >> 29) & 0x3
            imm = (immhi << 2) | immlo
            if imm & (1 << 20):
                imm -= 1 << 21
            apage = ((va) & ~0xFFF) + (imm << 12)
            if apage == page:
                # look ahead 4 insns for add xd, xd, #imm12
                for k in range(1, 5):
                    o2 = m.vm_to_off(va + 4 * k)
                    if o2 is None:
                        continue
                    w2 = struct.unpack_from("<I", data, o2)[0]
                    if (w2 & 0xFFC00000) == 0x91000000:  # add imm12 64
                        rd2 = w2 & 0x1F
                        rn2 = (w2 >> 5) & 0x1F
                        i2 = (w2 >> 10) & 0xFFF
                        if rn2 == rd and i2 == imm12 and rd2 == rd:
                            refs.append(va)
                            break
        va += 4
    L.append(f"[3] slot {hex(sv)} ({WANT[tgt]}): adrp+add refs = "
             f"{[hex(r) for r in refs[:20]]}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate86-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:300])
