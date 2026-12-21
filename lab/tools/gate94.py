"""gate94 -- forward trace from site-C's dispatch labels.

For each PAC site (braa/blraa xN, x17) in site-C fn (0x1001a7e88..0x1001a9000)
and in the external div-0x94f targets (0x1002d3f88/fb0, 0x1002aa74c/9b4,
0x1001ef584, 0x1001ef894 region):
  1. scan BACKWARD up to 60 insns for movz/movk building x17 -> diversity
  2. enumerate table slots with stored diversity == that value -> targets
  3. flag targets in CHAIN (wrapper/digest/verify-upper/0x10034xxxx)
Also: bl xrefs FROM each resolved target region to CHAIN fns.

Evidence: lab/logs/gate94-out.txt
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

TABLE = 0x1003E3FB0
CHAIN = {0x100344E6C: "CMS-entry", 0x10034A1D0: "verify-upper",
         0x1003469C4: "verify-mid", 0x100346D5C: "verify-mid2",
         0x100348644: "hash-picker", 0x1003446DC: "digest+DER",
         0x10034841C: "wrapper", 0x1003486D4: "hash-picker2",
         0x100344DA0: "digest-inner", 0x100342314: "ccec-helper",
         0x100342038: "rsa-helper", 0x100343DD4: "callback-reg"}

TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]


# precompute diversity -> [(idx, target)]
div_map: dict[int, list[tuple[int, int]]] = {}
for idx in range(0, 0x1000):
    sv = TABLE + idx * 8
    o = m.vm_to_off(sv)
    if o is None:
        continue
    q = struct.unpack_from("<Q", data, o)[0]
    if q == 0:
        continue
    div = (q >> 32) & 0xFFFF
    r = fixups.slot(sv)
    tgt = r[1] if isinstance(r, tuple) and len(r) >= 2 and isinstance(r[1], int) \
        else (r if isinstance(r, int) else None)
    if tgt:
        div_map.setdefault(div, []).append((idx, tgt))


def scan_pac_sites(start: int, end: int) -> list[tuple[int, str, str]]:
    """find PAC branches in [start,end), return (va, mnemonic, op_str)."""
    out = []
    va = start
    while va < end:
        o = m.vm_to_off(va)
        if o is None:
            va += 4
            continue
        ins = next(iter(md.disasm(data[o:o + 4], va)), None)
        if ins and ins.mnemonic in ("braa", "blraa", "braaz", "blraaz"):
            out.append((va, ins.mnemonic, ins.op_str))
        va += 4
    return out


def x17_value(site: int) -> int | None:
    """scan back from site for movz/movk sequence building x17."""
    vals: dict[int, int] = {}  # hw -> imm16
    va = site - 4
    found = False
    for _ in range(80):
        o = m.vm_to_off(va)
        if o is None:
            break
        w = struct.unpack_from("<I", data, o)[0]
        # MOVZ Xd: 1 10 100101 hw imm16 Rd  (mask 0xFF800000 == 0xD2800000)
        if (w & 0xFF800000) == 0xD2800000:
            rd = w & 0x1F
            hw = (w >> 21) & 3
            imm = (w >> 5) & 0xFFFF
            if rd == 17:
                vals[hw] = imm
                found = True
        # MOVK Xd: 1 11 100101 hw imm16 Rd (mask 0xFF800000 == 0xF2800000)
        elif (w & 0xFF800000) == 0xF2800000:
            rd = w & 0x1F
            hw = (w >> 21) & 3
            imm = (w >> 5) & 0xFFFF
            if rd == 17:
                vals[hw] = imm
                found = True
        elif found and (w & 0xFF000000) in (0x91000000, 0xD1000000,
                                            0x51000000, 0x11000000):
            # add/sub x17 -- x17 no longer a pure constant
            return None
        va -= 4
    if not found:
        return None
    v = 0
    for hw, imm in vals.items():
        v |= imm << (hw * 16)
    return v


REGIONS = [
    ("siteC", 0x1001A7E88, 0x1001A9000),
    ("tgt-0x1002d3f88", 0x1002D3F88, 0x1002D4300),
    ("tgt-0x1002d3fb0", 0x1002D3FB0, 0x1002D4300),
    ("tgt-0x1002aa74c", 0x1002AA74C, 0x1002AAB00),
    ("tgt-0x1002aa9b4", 0x1002AA9B4, 0x1002AAB00),
    ("tgt-0x1001ef584", 0x1001EF584, 0x1001EF8B8),
    ("tgt-0x1001ef894", 0x1001EF894, 0x1001EF9A0),
]

seen_divs: set[int] = set()
for name, lo, hi in REGIONS:
    sites = scan_pac_sites(lo, hi)
    L.append(f"[{name}] PAC sites: {len(sites)}")
    for va, mn, ops in sites:
        div = x17_value(va)
        L.append(f"    {hex(va)} {mn} {ops}  x17={hex(div) if div is not None else '?'}")
        if div is None or div in seen_divs:
            continue
        seen_divs.add(div)
        tgts = div_map.get(div, [])
        L.append(f"      diversity {hex(div)} -> {len(tgts)} slots:")
        for idx, t in tgts:
            tag = CHAIN.get(t, "")
            where = ("CHAIN!" if t in CHAIN else
                     "siteC" if 0x1001A7E88 <= t < 0x1001A9000 else
                     "verifyFSM" if 0x1001EF8B8 <= t < 0x1001F0600 else
                     "0x10034xxx" if 0x100340000 <= t < 0x100350000 else
                     "0x1002xxxx" if 0x100200000 <= t < 0x100300000 else
                     "0x1001xxxx" if 0x100100000 <= t < 0x100200000 else "other")
            L.append(f"        idx={hex(idx)} -> {hex(t)} [{where}] {tag}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate94-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:300])
