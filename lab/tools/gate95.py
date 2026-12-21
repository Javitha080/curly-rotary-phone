"""gate95 -- site-C forward dispatch graph (fixed x17 scanner).

x17_value: nearest preceding write to x17/xzr-w17; collect movz+movk;
abort only if a NON-constant write (reg-dependent op writing x17) or
pacibsp/function boundary is hit first.

For every PAC site in: site-C fn, 0x1002868ac fn (gate77 D/E target),
0x1002d3f88/fb0, 0x1002aa74c/9b4, 0x1001ef584, 0x1001ef894:
  div -> all table slots with stored diversity == div (idx 0..0x4000,
  fixups.slot() must resolve) -> targets, tagged CHAIN/region.
Cross-check against gate94b ground truth:
  0x1001a7f84=0x94f 0x1001a8040=0x8c0c 0x1001a813c=0x94f
  0x1001a8178=0x7de1 0x1001a81ec=0x4a7d 0x1001a823c=0x7de1
  0x1001a8290=0x7de1 0x1002d40c0=0xb02 0x1002d40ec=0xb720
  0x1002d4144=0x1e78

Evidence: lab/logs/gate95-out.txt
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

TABLE = 0x1003E3FB0
CHAIN = {0x100344E6C: "CMS-entry", 0x10034A1D0: "verify-upper",
         0x1003469C4: "verify-mid", 0x100346D5C: "verify-mid2",
         0x100348644: "hash-picker", 0x1003446DC: "digest+DER",
         0x10034841C: "wrapper", 0x1003486D4: "hash-picker2",
         0x100344DA0: "digest-inner", 0x100342314: "ccec-helper",
         0x100342038: "rsa-helper", 0x100343DD4: "callback-reg",
         0x1003413B8: "ingest-twin", 0x100340D54: "trampoline"}


def region(t: int) -> str:
    if t in CHAIN:
        return "CHAIN:" + CHAIN[t]
    if 0x1001A7E88 <= t < 0x1001A9000:
        return "siteC"
    if 0x1001EF8B8 <= t < 0x1001F0600:
        return "verifyFSM"
    if 0x1002868AC <= t < 0x100288000:
        return "fn2868ac"
    if 0x1002D3F00 <= t < 0x1002D4400:
        return "fn2d3f"
    if 0x1002AA700 <= t < 0x1002AAC00:
        return "fn2aa7"
    if 0x100340000 <= t < 0x100350000:
        return "0x10034xxx"
    if 0x100100000 <= t < 0x100200000:
        return "0x1001xxxx"
    if 0x100200000 <= t < 0x100300000:
        return "0x1002xxxx"
    return "other"


# ---- diversity -> [(idx, target)] over a WIDE idx range ----
div_map: dict[int, list[tuple[int, int]]] = {}
for idx in range(0, 0x4000):
    sv = TABLE + idx * 8
    o = m.vm_to_off(sv)
    if o is None:
        continue
    q = struct.unpack_from("<Q", data, o)[0]
    if q == 0:
        continue
    r = fixups.slot(sv)
    tgt = r[1] if isinstance(r, tuple) and len(r) >= 2 and isinstance(r[1], int) \
        else (r if isinstance(r, int) else None)
    if tgt:
        div_map.setdefault((q >> 32) & 0xFFFF, []).append((idx, tgt))
L.append(f"[0] diversifiers with >=1 resolvable slot: {len(div_map)}")

# ---- fixed x17 scanner ----
def x17_value(site: int) -> int | None:
    """Nearest preceding constant write to x17.

    Backward scan: Phase1 collects the constant build (movk's precede the
    movz in backward order); Phase2 (after hw0 movz found) accepts only
    consecutive movk x17, then stops at the first other instruction.
    Any non-constant write to x17 before hw0 => None. pacibsp => None.
    """
    READ_ONLY = {"cbz", "cbnz", "tbz", "tbnz", "cmp", "ccmp", "tst",
                 "br", "blr", "braa", "blraa", "braaz", "blraaz",
                 "b", "bl", "ret", "b.al"}
    vals: dict[int, int] = {}
    va = site - 4
    found_hw0 = False
    for _ in range(96):
        o = m.vm_to_off(va)
        if o is None:
            return None
        w = struct.unpack_from("<I", data, o)[0]
        if w == 0xD503233F:  # pacibsp: function boundary
            return None if not found_hw0 else _join(vals)
        ins = next(iter(md.disasm(data[o:o + 4], va)), None)
        rd = w & 0x1F
        is_movz = (w & 0xFF800000) in (0xD2800000, 0x52800000)
        is_movk = (w & 0xFF800000) in (0xF2800000, 0x72800000)
        if found_hw0:
            # Phase2: only a consecutive movk x17 extends the group
            if is_movk and rd == 17:
                vals[(w >> 21) & 3] = (w >> 5) & 0xFFFF
                va -= 4
                continue
            return _join(vals)
        if is_movz and rd == 17:
            vals[(w >> 21) & 3] = (w >> 5) & 0xFFFF
            if (w >> 21) & 3 == 0:
                found_hw0 = True
            va -= 4
            continue
        if is_movk and rd == 17:
            vals[(w >> 21) & 3] = (w >> 5) & 0xFFFF
            va -= 4
            continue
        if found_hw0:
            # only a consecutive movk x17 may extend the group; anything
            # else (including reads of x17) ends the scan
            return _join(vals)
        # Phase1: non-constant write to x17 => the site's value is dirty
        writes17 = False
        if ins and ins.op_str and not str(ins.mnemonic).startswith("b."):
            ops = [x.strip() for x in ins.op_str.split(",")]
            if ops and ops[0] in ("x17", "w17") \
                    and ins.mnemonic not in READ_ONLY:
                writes17 = True
        if writes17:
            return None
        va -= 4
    return None


def _join(vals: dict[int, int]) -> int | None:
    if 0 not in vals:
        return None
    v = 0
    for hw, imm in vals.items():
        v |= imm << (hw * 16)
    return v


# ---- collect PAC sites per region ----
REGIONS = [
    ("siteC", 0x1001A7E88, 0x1001A9000),
    ("fn2868ac", 0x1002868AC, 0x100288000),
    ("fn2d3f", 0x1002D3F00, 0x1002D4400),
    ("fn2aa7", 0x1002AA700, 0x1002AAC00),
    ("preFSM", 0x1001EF500, 0x1001EF8B8),
    ("FSMhead", 0x1001EF894, 0x1001EF9A0),
]

EXPECT = {0x1001A7F84: 0x94F, 0x1001A8040: 0x8C0C, 0x1001A813C: 0x94F,
          0x1001A8178: 0x7DE1, 0x1001A81EC: 0x4A7D, 0x1001A823C: 0x7DE1,
          0x1001A8290: 0x7DE1, 0x1002D40C0: 0xB02, 0x1002D40EC: 0xB720,
          0x1002D4144: 0x1E78}

GRAPH: dict[int, list[tuple[int, str, int | None]]] = {}
mismatch = []
for name, lo, hi in REGIONS:
    va = lo
    sites: list[tuple[int, str, str]] = []
    while va < hi:
        o = m.vm_to_off(va)
        if o is None:
            va += 4
            continue
        ins = next(iter(md.disasm(data[o:o + 4], va)), None)
        if ins and ins.mnemonic in ("braa", "blraa", "braaz", "blraaz"):
            sites.append((va, ins.mnemonic, ins.op_str))
        va += 4
    L.append(f"[{name}] PAC sites: {len(sites)}")
    for va, mn, ops in sites:
        div = x17_value(va)
        if va in EXPECT and div != EXPECT[va]:
            mismatch.append((va, div, EXPECT[va]))
        tag = ""
        if div is None:
            L.append(f"    {hex(va)} {mn} {ops}  x17=?")
            continue
        slots = div_map.get(div, [])
        # narrow: prefer targets outside siteC-fn itself only if many
        L.append(f"    {hex(va)} {mn} {ops}  x17={hex(div)} "
                 f"-> {len(slots)} slots")
        GRAPH[va] = []
        for idx, t in slots:
            L.append(f"        idx={hex(idx)} -> {hex(t)} [{region(t)}]")
            GRAPH[va].append((idx, region(t), t))

L.append(f"[x] scanner mismatches vs gate94b: {mismatch}")

# ---- level-2: for divs seen, if a target is a NEW region (fn2868ac etc.
# already scanned above), also show idx FORM context: print ldr line ----
out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate95-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:300])
