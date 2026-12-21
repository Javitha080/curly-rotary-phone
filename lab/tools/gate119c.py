"""gate119c -- inspect raw __objc_selrefs values for our two methname VAs
(chained-fixup encoding check)."""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
m = M.MachO(str(BIN))
d = m.data

targets = {0x1003C7534, 0x1003C5B9F}

for sect in m.sections:
    if sect["name"] == "__objc_selrefs":
        va0, sz = sect["addr"], sect["size"]
        o = m.vm_to_off(va0)
        print(f"selrefs {hex(va0)}..{hex(va0 + sz)} size={sz}")
        vals = {}
        for off in range(0, sz, 8):
            v = struct.unpack_from("<Q", d, o + off)[0]
            vals.setdefault(v, []).append(va0 + off)
        # print distinct value patterns
        print(f"distinct raw values: {len(vals)}")
        # show a few
        for i, (v, slots) in enumerate(vals.items()):
            if i < 12:
                print(f"  raw {v:#018x} x{len(slots)} first={hex(slots[0])}")
        # check decoded forms
        for t in targets:
            hits = []
            for v, slots in vals.items():
                for cand in (v, (v & 0xFFFFFFFF) | 0x100000000,
                             v & 0xFFFFFFFFFFFF):
                    if cand == t:
                        hits.append((v, slots))
            print(f"target {hex(t)}: {len(hits)} raw matches")
            for v, slots in hits[:3]:
                print(f"    raw {v:#018x} slots={[hex(s) for s in slots[:4]]}")

# also: maybe selrefs point into __objc_methname via plain ptr; show which
# raw values fall inside methname range
mn = [s for s in m.sections if s["name"] == "__objc_methname"][0]
lo, hi = mn["addr"], mn["addr"] + mn["size"]
print(f"\nmethname range {hex(lo)}..{hex(hi)}")
for sect in m.sections:
    if sect["name"] == "__objc_selrefs":
        va0, sz = sect["addr"], sect["size"]
        o = m.vm_to_off(va0)
        inrange = 0
        for off in range(0, sz, 8):
            v = struct.unpack_from("<Q", d, o + off)[0]
            dv = (v & 0xFFFFFFFF) | 0x100000000
            if lo <= v < hi or lo <= dv < hi:
                inrange += 1
        print(f"selrefs in methname range: {inrange}/{sz // 8}")
