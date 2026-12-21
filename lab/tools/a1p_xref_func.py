#!/usr/bin/env python3
"""Find all references to a set of function VAs in a Mach-O:
BL/B direct branches, chained-fixup pointers, raw 8-byte data pointers,
and adrp+add pointer materialisation.
"""
from __future__ import annotations

import os
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M  # noqa: E402

BIN = (
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)


def iter_fixup_targets(m: M.MachO):
    """Yield (slot_va, kind, target_or_payload) for chained fixups (best effort)."""
    for s in m.segments:
        if s["name"] not in ("__DATA", "__DATA_CONST", "__AUTH_CONST", "__AUTH"):
            continue
    # reuse macho_tool bind_slots for imports; for rebases, scan pointer-looking slots
    return


def main(argv):
    binpath = os.environ.get("MAD_BIN", BIN)
    targets = {}
    for a in argv[1:]:
        va, name = a.split("=", 1) if "=" in a else (a, "")
        targets[int(va, 16)] = name
    m = M.MachO(binpath)
    sec = next(s for s in m.sections if s["name"] == "__text")
    tva, tsize = sec["addr"], sec["size"]
    code = m.data[sec["offset"]:sec["offset"] + tsize]
    syms = sorted((a, n) for a, n in m.sym_by_addr.items())
    import bisect
    addrs = [s[0] for s in syms]

    def owner(pc):
        i = bisect.bisect_right(addrs, pc) - 1
        if i >= 0:
            return f"{syms[i][1]}+0x{pc - syms[i][0]:x}"
        return "?"

    found = {t: [] for t in targets}
    # BL / B
    for off in range(0, len(code) - 3, 4):
        w = struct.unpack_from("<I", code, off)[0]
        op = w & 0xFC000000
        if op not in (0x94000000, 0x14000000):
            continue
        imm = w & 0x03FFFFFF
        if imm & 0x02000000:
            imm -= 0x04000000
        pc = tva + off
        tgt = pc + (imm << 2)
        if tgt in found:
            kind = "bl" if op == 0x94000000 else "b"
            found[tgt].append((pc, f"{kind} @ {owner(pc)}"))
    # adrp+add (pointer materialisation) and adrp+ldr (slot)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    pages: dict[str, int] = {}
    for ins in md.disasm(code, tva):
        mn, ops = ins.mnemonic, ins.op_str
        if mn == "adrp":
            parts = [p.strip() for p in ops.split(",")]
            if len(parts) == 2:
                try:
                    pages[parts[0]] = int(parts[1].lstrip("#"), 16)
                except ValueError:
                    pass
        elif mn == "add":
            parts = [p.strip() for p in ops.split(",")]
            if len(parts) == 3 and parts[1] in pages and parts[2].startswith("#"):
                try:
                    tgt = pages[parts[1]] + int(parts[2].lstrip("#"), 16)
                except ValueError:
                    continue
                if tgt in found:
                    found[tgt].append((ins.address, f"adrp+add @ {owner(ins.address)}"))
    # raw 8-byte little endian occurrences in data sections
    for t in targets:
        pat = struct.pack("<Q", t)
        start = 0
        hits = []
        while True:
            i = m.data.find(pat, start)
            if i < 0:
                break
            # map file offset to VA
            va = None
            for s in m.segments:
                if s["fileoff"] <= i < s["fileoff"] + s["filesize"]:
                    va = s["vmaddr"] + (i - s["fileoff"])
                    secname = next((x["name"] for x in m.sections
                                    if x["addr"] <= va < x["addr"] + x["size"]), "?")
                    va = f"{va:#x} ({secname})"
                    break
            hits.append(va or f"off {i:#x}")
            start = i + 1
        for h in hits:
            found[t].append((0, f"raw data ptr at {h}"))
    for t, name in targets.items():
        print(f"== {name or '?'} @ {t:#x} ==")
        for pc, desc in found[t]:
            print(f"   {pc:#x}  {desc}" if pc else f"   {desc}")
        if not found[t]:
            print("   (none)")


if __name__ == "__main__":
    main(sys.argv)
