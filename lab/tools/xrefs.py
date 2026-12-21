#!/usr/bin/env python3
"""Whole-__text call graph for the 24B156 mobileactivationd.

Disassembles every instruction in __TEXT,__text once, records direct branch
targets and stub-resolved imports, then answers callers/callees queries.

usage:
  python xrefs.py build
  python xrefs.py callers 0x1002f401c
  python xrefs.py callees 0x1002f401c
  python xrefs.py callers-sym _use_hactivation
"""
import json
import os
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M

BIN = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "pulled", "ipsw-24B156", "mobileactivationd")
CACHE = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "disasm", "agent2", "callgraph.json")


def build():
    m = M.MachO(BIN)
    text = next(s for s in m.sections if s["name"] == "__text")
    code = m.read(text["addr"], text["size"])
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = False
    edges = []          # (from, to, kind)
    for insn in md.disasm(code, text["addr"]):
        mn = insn.mnemonic
        if mn not in ("bl", "b", "cbz", "cbnz", "tbz", "tbnz", "b.eq", "b.ne", "b.hi", "b.ls", "b.cs", "b.cc", "b.mi", "b.pl", "b.vs", "b.vc", "b.gt", "b.le", "b.al"):
            continue
        ops = insn.op_str
        tgt = None
        if ops.startswith("#0x"):
            try:
                tgt = int(ops.split(",")[-1].lstrip("#"), 16) if "," in ops else int(ops.lstrip("#"), 16)
            except ValueError:
                tgt = None
        if tgt is None:
            continue
        kind = "call" if mn == "bl" else "branch"
        edges.append((insn.address, tgt, kind))
    # resolve stubs
    stub_names = {}
    for _, tgt, kind in edges:
        if kind != "call":
            continue
        if tgt not in stub_names and m.section_of(tgt) in ("__TEXT,__stubs", "__TEXT,__auth_stubs", "__TEXT,__objc_stubs"):
            stub_names[tgt] = m.stub_name(tgt)
    out = {
        "binary_sha256": "099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572",
        "text": {"addr": text["addr"], "size": text["size"]},
        "edges": edges,
        "stubs": {f"{k:#x}": v for k, v in stub_names.items() if v},
        "symbols": {f"{v:#x}": n for (n, t, s, d, v) in m.symbols if v},
    }
    os.makedirs(os.path.dirname(CACHE), exist_ok=True)
    with open(CACHE, "w") as f:
        json.dump(out, f)
    print(f"edges={len(edges)} stubs={len(out['stubs'])} -> {CACHE}")
    return out


def load():
    if not os.path.exists(CACHE):
        return build()
    with open(CACHE) as f:
        return json.load(f)


def name_of(g, addr):
    s = g["symbols"].get(f"{addr:#x}")
    if s:
        return s
    st = g["stubs"].get(f"{addr:#x}")
    return st


def main(argv):
    if len(argv) < 2:
        print(__doc__)
        return 1
    cmd = argv[1]
    if cmd == "build":
        build()
        return 0
    g = load()
    if cmd in ("callers", "callees"):
        a = int(argv[2], 16)
        key = 1 if cmd == "callers" else 0
        for e in g["edges"]:
            if e[key] == a and (e[2] == "call" or cmd == "callers"):
                other = e[0] if key == 1 else e[1]
                nm = name_of(g, other)
                print(f"{e[0]:#x} -> {e[1]:#x}  {e[2]:8s} {nm or ''}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
