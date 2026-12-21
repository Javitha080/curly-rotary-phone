"""gate90 -- walk the verify call tree UP from 0x100348644 / 0x1003446dc.

For each enclosing fn: bl xrefs -> parent. Print tree levels until we hit
the FSM/dispatch region (0x1001xxxx/0x1002xxxx) or a fn with no bl xrefs
(PAC-indirect entry -- report its diversifier MOVZ + nearest table slot).

Evidence: lab/logs/gate90-out.txt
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

TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]

# precompute all bl edges once: target -> [srcs]
edges: dict[int, list[int]] = {}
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
        tgt = va + imm * 4
        edges.setdefault(tgt, []).append(va)
    va += 4


def enclosing_fn(va: int) -> int:
    for a in range(va, max(TSTART, va - 0x20000), -4):
        o = m.vm_to_off(a)
        if o is None:
            break
        w = struct.unpack_from("<I", data, o)[0]
        if w in (0xD503233F, 0xD503237F):
            return a
    return va


def pac_diversifier_at(fn: int) -> list[str]:
    """scan first 0x400 bytes of fn for MOVZ diversifiers (gate79 mask)."""
    out = []
    va = fn
    for _ in range(256):
        o = m.vm_to_off(va)
        if o is None:
            break
        w = struct.unpack_from("<I", data, o)[0]
        if (w & 0xFF800000) == 0xD2800000:
            hw = (w >> 21) & 3
            imm16 = (w >> 5) & 0xFFFF
            if hw == 0:
                out.append(hex(va) + f" movz x{w & 0x1f}, #{hex(imm16)}")
        va += 4
    return out


seen: set[int] = set()
queue: list[tuple[int, int]] = [(0x100348644, 0), (0x1003446DC, 0)]
visited_fns: set[int] = set()
while queue:
    fn, depth = queue.pop(0)
    if fn in visited_fns or depth > 7:
        continue
    visited_fns.add(fn)
    xs = edges.get(fn, [])
    # dedupe to enclosing fns
    parents = sorted({enclosing_fn(x) for x in xs})
    indent = "  " * depth
    region = ("FSM/DISPATCH" if 0x100100000 <= fn < 0x100300000 else "")
    L.append(f"{indent}fn {hex(fn)} depth={depth} parents={[hex(p) for p in parents]} {region}")
    if not parents:
        divs = pac_diversifier_at(fn)
        L.append(f"{indent}  NO bl-xrefs (PAC entry?) movz={divs[:8]}")
        continue
    for p in parents:
        if p not in visited_fns:
            queue.append((p, depth + 1))

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate90-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:300])
