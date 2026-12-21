#!/usr/bin/env python3
"""Find BL callers of a selector in Setup.app.

Resolves the selector's __objc_selrefs slot, finds the objc stub that loads it,
then scans __text for direct BLs to that stub.

    python lab/tools/sel_callers.py initWithActivationRecordDictionary:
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


def decoder(blob: bytes, base: int):
    out = []
    for off in range(0, len(blob) - 3, 4):
        w = struct.unpack_from("<I", blob, off)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x03FFFFFF
            if imm & (1 << 25):
                imm -= 1 << 26
            out.append((base + off, base + off + imm * 4, "bl"))
        elif (w & 0xFC000000) == 0x14000000:
            imm = w & 0x03FFFFFF
            if imm & (1 << 25):
                imm -= 1 << 26
            out.append((base + off, base + off + imm * 4, "b"))
    return out


def main(argv) -> int:
    needle = argv[1]
    g = json.load(open(CACHE, encoding="utf-8"))
    methods = json.load(open(os.path.join(HERE, "..", "analysis", "setup_methods.json"),
                             encoding="utf-8"))["methods"]
    imps = sorted((int(k, 16), v) for k, v in methods.items())

    m = M.MachO(BIN)
    selrefs = next(s for s in m.sections if s["name"] == "__objc_selrefs")
    slot = None
    for off in range(0, selrefs["size"], 8):
        s = selrefs["addr"] + off
        v = struct.unpack("<Q", m.read(s, 8))[0]
        tgt = BASE + (v & 0x7FFFFFFFFFF)
        name = (m.read(tgt, 300) or b"").split(b"\0")[0].decode("utf-8", "replace")
        if needle.lower() in name.lower():
            slot = s
            print(f"selref {s:#x} {name!r}")
            break
    if slot is None:
        print("no selref")
        return 2

    stubs = [s for s in m.sections if s["name"] in ("__objc_stubs", "__auth_stubs")]
    stub_addr = None
    for sec in stubs:
        blob = m.read(sec["addr"], sec["size"])
        for off in range(0, sec["size"] - 12, 4):
            w0 = struct.unpack_from("<I", blob, off)[0]
            if (w0 & 0x9F00001F) != 0x90000001:      # adrp x1
                continue
            immlo = (w0 >> 29) & 3
            immhi = (w0 >> 5) & 0x7FFFF
            imm = (immhi << 2) | immlo
            if imm & (1 << 20):
                imm -= 1 << 21
            page = ((sec["addr"] + off) & ~0xFFF) + (imm << 12)
            w1 = struct.unpack_from("<I", blob, off + 4)[0]
            if (w1 & 0xFFC00000) != 0xF9400000:
                continue
            imm12 = (w1 >> 10) & 0xFFF
            if page + imm12 * 8 == slot:
                stub_addr = sec["addr"] + off
                break
        if stub_addr:
            break
    if stub_addr is None:
        print("no stub")
        return 2
    print(f"stub {stub_addr:#x}")

    text = next(s for s in m.sections if s["name"] == "__text")
    blob = m.read(text["addr"], text["size"])
    for pc, tgt, kind in decoder(blob, text["addr"]):
        if tgt != stub_addr:
            continue
        owner = None
        for imp, name in imps:
            if imp <= pc:
                owner = (imp, name)
            else:
                break
        print(f"   {kind} at {pc:#x}  in {owner[1] if owner else '?'}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
