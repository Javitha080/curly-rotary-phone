"""Find code xrefs to a CFString/cstring/target VA in mobileactivationd,
resolving dyld chained-fixup const slots.

Usage:
  python find_refs.py cf <literal> [...]      # CFString object by content
  python find_refs.py va <va> [...]           # target VA (cfstring/cstring/function)
"""
from __future__ import annotations

import bisect
import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import fixups as F            # noqa: E402
import _xrefs as X            # noqa: E402

RAW = F.RAW


# --- symbol helper ---------------------------------------------------------
_p = pathlib.Path(F.BIN)
_raw, _segs, _st = X.parse(_p)
syms = X.load_syms(_raw, _st)
SADDR = [a for a, _n in syms]


def containing(va: int) -> str:
    i = bisect.bisect_right(SADDR, va) - 1
    if i >= 0:
        a, n = syms[i]
        return f"{n}+{va - a:#x}" if va != a else n
    return ""


# --- chained target -> slots ----------------------------------------------
TARGET_SLOTS: dict[int, list[int]] = {}
for _va, _kind, _payload in F.iter_fixups():
    if _kind == "rebase":
        TARGET_SLOTS.setdefault(_payload, []).append(_va)


def find_cfstring_va(lit: str) -> list[int]:
    return [va for va, s in F.find_cfstrings(lit) if s == lit]


# --- code scan -------------------------------------------------------------
TEXT = None
for nm, vm, vs, fo, fs in F.SEGS:
    if nm == "__TEXT":
        TEXT = (vm, fo, fs)
TVM, TFO, TFS = TEXT

words = []
p = TFO
while p + 4 <= TFO + TFS:
    w = struct.unpack_from("<I", RAW, p)[0]
    words.append((TVM + (p - TFO), w))
    p += 4
BYPC = {pc: w for pc, w in words}


def dec_adrp(w, pc):
    if (w & 0x9F000000) != 0x90000000:
        return None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= 1 << 21
    return (pc & ~0xFFF) + (imm << 12), (w & 0x1F)


def dec_add(w):
    if (w & 0x7F000000) != 0x11000000 or not (w >> 31) & 1:
        return None
    shift = (w >> 22) & 3
    imm = (w >> 10) & 0xFFF
    if shift == 1:
        imm <<= 12
    return imm, (w & 0x1F), ((w >> 5) & 0x1F)


def dec_ldr_uoff(w):
    if (w & 0xFFC00000) != 0xF9400000:
        return None
    imm = ((w >> 10) & 0xFFF) * 8
    return imm, (w >> 5) & 0x1F, w & 0x1F


def dec_ldr_lit(w):
    # LDR (literal) 64-bit: 0x58000000 mask 0xFF000000
    if (w & 0xFF000000) != 0x58000000:
        return None
    imm = (w >> 5) & 0x7FFFF
    if imm & (1 << 18):
        imm -= 1 << 19
    return imm * 4, w & 0x1F


def refs_to(target_slots: set[int], direct_targets: set[int]):
    out = []
    for pc, w in words:
        ad = dec_adrp(w, pc)
        if not ad:
            continue
        page, rd = ad
        nw = BYPC.get(pc + 4)
        if nw is None:
            continue
        ai = dec_add(nw)
        if ai and ai[2] == rd:
            imm, _rn, rdd = ai
            va = page + imm
            if va in direct_targets or va in target_slots:
                out.append((pc, "adrp+add", rdd, va))
            continue
        ld = dec_ldr_uoff(nw)
        if ld and ld[1] == rd:
            imm, _rn, rdd = ld
            slot = page + imm
            if slot in target_slots or slot in direct_targets:
                out.append((pc, "adrp+ldr", rdd, slot))
            continue
        ll = dec_ldr_lit(w)
        if ll:
            imm, rdd = ll
            slot = pc + imm
            if slot in target_slots or slot in direct_targets:
                out.append((pc, "ldr-lit", rdd, slot))
    return out


def report(target: int, label: str):
    slots = set(TARGET_SLOTS.get(target, []))
    print(f"== {label} @ {target:#x}  slots={[hex(s) for s in sorted(slots)]}", flush=True)
    for pc, kind, rd, at in refs_to(slots, {target}):
        print(f"   {pc:#x} {kind} x{rd} via {at:#x}  {containing(pc)}", flush=True)
    # also look for imm19 ldr literal directly holding target
    # (handled via refs_to direct_targets only when slot==target; scan raw separately)
    for pc, w in words:
        ll = dec_ldr_lit(w)
        if not ll:
            continue
        imm, rdd = ll
        lit = pc + imm
        if lit in slots:
            print(f"   {pc:#x} ldr-lit x{rdd} -> slot {lit:#x}  {containing(pc)}", flush=True)


def main() -> int:
    if len(sys.argv) < 3:
        print(__doc__)
        return 2
    mode = sys.argv[1]
    for arg in sys.argv[2:]:
        if mode == "cf":
            vas = find_cfstring_va(arg)
            if not vas:
                print(f"== {arg}: no cfstring")
                continue
            for va in vas:
                report(va, f'cf"{arg}"')
        else:
            report(int(arg, 0), arg)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
