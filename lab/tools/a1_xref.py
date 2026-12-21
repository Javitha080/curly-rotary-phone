#!/usr/bin/env python3
"""Find all references (BL, ADRP+ADD, pointer fixups, raw) to a VA."""
from __future__ import annotations

import pathlib
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import macho_tool as M  # noqa: E402
import fixups as F  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
TARGETS = [int(x, 0) for x in sys.argv[1:]] or [0x100320c30]
BASE = 0x100000000


def main() -> int:
    m = M.MachO(str(BIN))
    for t in TARGETS:
        print(f"== refs to 0x{t:x} ==")
        # chained fixup slots
        found = 0
        for va, kind, payload in F.iter_fixups():
            if kind in ("rebase", "auth") and payload == t:
                sym = m.sym_by_addr.get(va, "")
                print(f"  fixup slot 0x{va:x} {sym} ({m.section_of(va)})")
                found += 1
        if not found:
            print("  no fixup slots")
        # ADRP+ADD pairs to exact VA, and ADRP+LDR via slots
        sec = next(s for s in m.sections if s["name"] == "__text")
        code = m.data[sec["offset"]:sec["offset"] + sec["size"]]
        md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
        pages = {}
        hits = []
        for ins in md.disasm(code, sec["addr"]):
            if ins.mnemonic == "adrp":
                parts = [p.strip() for p in ins.op_str.split(",")]
                if len(parts) == 2:
                    try:
                        pages[parts[0]] = int(parts[1].lstrip("#"), 16)
                    except ValueError:
                        pass
            elif ins.mnemonic in ("add", "ldr", "str"):
                parts = [p.strip() for p in ins.op_str.split(",")]
                if len(parts) >= 2 and parts[1] in pages:
                    try:
                        if ins.mnemonic == "add" and len(parts) == 3 and parts[2].startswith("#"):
                            tgt = pages[parts[1]] + int(parts[2].lstrip("#"), 16)
                            if tgt == t:
                                hits.append((ins.address, "adrp+add", ins.op_str))
                        elif "[" in ins.op_str and "]" in ins.op_str:
                            inside = ins.op_str[ins.op_str.index("[") + 1:ins.op_str.index("]")]
                            ip = [p.strip() for p in inside.split(",")]
                            if len(ip) == 2 and ip[0] in pages and ip[1].startswith("#"):
                                tgt = pages[ip[0]] + int(ip[1].lstrip("#"), 16)
                                k = F.slot(tgt)
                                if k and k[0] in ("rebase", "auth") and k[1] == t:
                                    hits.append((ins.address, "adrp+mem-slot->ref", f"{ins.op_str} slot=0x{tgt:x}"))
                                elif tgt == t:
                                    hits.append((ins.address, "adrp+mem-direct", ins.op_str))
                    except ValueError:
                        pass
        for pc, kind, ops in hits:
            print(f"  code 0x{pc:x} {kind} {ops} in {m.symbol_at(pc)}")
        if not hits:
            print("  no adrp/add refs")
        # raw 32-bit low pointer occurrences in data sections
        low = struct.pack("<I", t & 0xFFFFFFFF)
        for s in m.sections:
            if not s["size"] or s["name"] in ("__text", "__stubs", "__stub_helper"):
                continue
            blob = m.data[s["offset"]:s["offset"] + s["size"]]
            idx = blob.find(low)
            if idx >= 0:
                print(f"  raw low32 in {s['name']} at 0x{s['addr']+idx:x} (first)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
