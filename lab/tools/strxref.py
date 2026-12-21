#!/usr/bin/env python3
"""String/CFString/xref index for the 24B156 mobileactivationd.

Builds:
  cstrings  : vmaddr -> text in __TEXT,__cstring
  cfstrings : vmaddr of __DATA_CONST,__cfstring object -> text
  refs      : vmaddr -> [(code_addr, kind)] for adrp/add and adrp/ldr pairs

usage:
  python strxref.py find FDRBlob
  python strxref.py refs FDRBlob
  python strxref.py at 0x1003eeda8
"""
import json
import os
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M

HERE = os.path.dirname(os.path.abspath(__file__))
BIN = os.path.join(HERE, "..", "pulled", "ipsw-24B156", "mobileactivationd")
CACHE = os.path.join(HERE, "..", "disasm", "agent2", "strxref.json")
BASE = 0x100000000


def _cstr_at(m, addr):
    i = 0
    out = bytearray()
    while i < 512:
        b = m.read(addr + i, 1)
        if not b or b[0] == 0:
            break
        out += b
        i += 1
    return out.decode("utf-8", "replace")


def build():
    m = M.MachO(BIN)
    cstr_sec = next(s for s in m.sections if s["name"] == "__cstring")
    cf_sec = next(s for s in m.sections if s["name"] == "__cfstring")
    text = next(s for s in m.sections if s["name"] == "__text")

    cstrings = {}
    blob = m.read(cstr_sec["addr"], cstr_sec["size"]) or b""
    i = 0
    while i < len(blob):
        j = blob.find(b"\0", i)
        if j < 0:
            break
        if j > i:
            s = blob[i:j].decode("utf-8", "replace")
            if all(32 <= ord(c) < 127 for c in s):
                cstrings[cstr_sec["addr"] + i] = s
        i = j + 1

    cfstrings = {}
    for off in range(0, cf_sec["size"], 32):
        a = cf_sec["addr"] + off
        raw = m.read(a, 32)
        if not raw or len(raw) < 32:
            continue
        ptr = struct.unpack_from("<Q", raw, 16)[0]
        ln = struct.unpack_from("<Q", raw, 24)[0]
        t = ptr & 0x7FFFFFFFFFF
        if 0 < ln < 512 and t < 0x400000:
            s = _cstr_at(m, BASE + t)
            if s:
                cfstrings[a] = s

    # adrp/add and adrp/ldr reference index
    code = m.read(text["addr"], text["size"])
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    refs = {}
    insns = list(md.disasm(code, text["addr"]))
    for idx, insn in enumerate(insns):
        if insn.mnemonic != "adrp":
            continue
        ops = insn.op_str.split(",")
        if len(ops) != 2:
            continue
        try:
            reg = ops[0].strip()
            page = int(ops[1].strip().lstrip("#"), 16)
        except ValueError:
            continue
        for k in range(1, 4):
            if idx + k >= len(insns):
                break
            ni = insns[idx + k]
            parts = [p.strip() for p in ni.op_str.split(",")]
            if ni.mnemonic == "add" and len(parts) == 3 and parts[1] == reg:
                try:
                    imm = int(parts[2].lstrip("#"), 16)
                except ValueError:
                    break
                tgt = page + imm
                refs.setdefault(tgt, []).append([insn.address, "add"])
                break
            if ni.mnemonic in ("ldr", "ldrb", "ldrh", "ldrsw"):
                # ldr Xd, [Xn, #imm]
                if not ni.op_str.split(",")[1].strip().startswith("["):
                    continue
                if reg not in ni.op_str:
                    continue
                try:
                    disp = ni.op_str.split("#")[1].rstrip("]")
                    imm = int(disp, 16)
                except (IndexError, ValueError):
                    break
                slot = page + imm
                refs.setdefault(slot, []).append([insn.address, "ldr"])
                break
            if ni.mnemonic not in ("nop",):
                break
    out = {
        "cstrings": {f"{k:#x}": v for k, v in cstrings.items()},
        "cfstrings": {f"{k:#x}": v for k, v in cfstrings.items()},
        "refs": {f"{k:#x}": v for k, v in refs.items()},
    }
    os.makedirs(os.path.dirname(CACHE), exist_ok=True)
    with open(CACHE, "w") as f:
        json.dump(out, f)
    print(f"cstrings={len(cstrings)} cfstrings={len(cfstrings)} refs={len(refs)}")
    return out


def load():
    if not os.path.exists(CACHE):
        return build()
    with open(CACHE) as f:
        return json.load(f)


def main(argv):
    if len(argv) < 2:
        print(__doc__)
        return 1
    cmd = argv[1]
    if cmd == "build":
        build()
        return 0
    g = load()
    pat = argv[2] if len(argv) > 2 else ""
    if cmd == "find":
        for k, v in g["cstrings"].items():
            if pat in v:
                print(f"cstr {k}  {v!r}")
        for k, v in g["cfstrings"].items():
            if pat in v:
                print(f"cfstr {k}  {v!r}")
    elif cmd == "refs":
        objs = [k for k, v in g["cfstrings"].items() if pat in v]
        objs += [k for k, v in g["cstrings"].items() if pat in v]
        for o in objs:
            print(f"== {o} {g['cfstrings'].get(o) or g['cstrings'].get(o)!r}")
            for addr, kind in g["refs"].get(o, []):
                print(f"   {addr:#x} ({kind})")
    elif cmd == "at":
        print(g["cstrings"].get(pat) or g["cfstrings"].get(pat))
        for addr, kind in g["refs"].get(pat, []):
            print(f"   ref {addr:#x} ({kind})")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
