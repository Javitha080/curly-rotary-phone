#!/usr/bin/env python3
"""Find code refs to a selector's __objc_selrefs slot in Setup.app.

    python lab/tools/selref_xrefs.py initWithActivationRecordDictionary:
    python lab/tools/selref_xrefs.py _loadDebugRestoreStateFileIfNeededIntoPreferences:
"""
from __future__ import annotations

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M

HERE = os.path.dirname(os.path.abspath(__file__))
BIN = os.path.join(HERE, "..", "..", "analysis", "rootfs_extract", "Applications",
                   "Setup.app", "Setup")
CACHE = os.path.join(HERE, "..", "analysis", "setup_strxref.json")
BASE = 0x100000000


def main(argv) -> int:
    needle = argv[1]
    g = json.load(open(CACHE, encoding="utf-8"))
    refs = g["refs"]
    m = M.MachO(BIN)
    selrefs = next(s for s in m.sections if s["name"] == "__objc_selrefs")
    found = 0
    for off in range(0, selrefs["size"], 8):
        slot = selrefs["addr"] + off
        raw = m.read(slot, 8)
        if not raw:
            continue
        v = struct.unpack("<Q", raw)[0]
        tgt = BASE + (v & 0x7FFFFFFFFFF)
        s = (m.read(tgt, 300) or b"").split(b"\0")[0].decode("utf-8", "replace")
        if needle.lower() not in s.lower():
            continue
        found += 1
        print(f"selref {slot:#x}  {s!r}")
        for code, kind in refs.get(f"{slot:#x}", []):
            print(f"   used at {code:#x} ({kind})")
    print(f"--- {found} matching selrefs ---")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
