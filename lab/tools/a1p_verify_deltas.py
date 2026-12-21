#!/usr/bin/env python3
"""Verify remaining normaliser deltas in a1p_diffsift_out.txt are layout-only.

1. ldr/str/lDRB pairs `[REG, #immA]` -> `[REG, #immB]`: resolve REG's adrp page(s)
   from the function body in each binary and compare describe_va at page+imm.
2. `data:__TEXT,__cstring@0xA` -> `@0xB` / oslogstring: compare raw bytes at the
   two addresses in their own binaries.
3. report anything else.
"""
from __future__ import annotations

import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M
import fixups2 as FX
import a1p_diff as D
import a1p_funcs as A
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"
SIFT = r"lab\logs\a1p_diffsift_out.txt"

RE_HEAD = re.compile(r"^### (.+?)  \(\d+ kept / \d+ total groups\)  hdr=\('(.+?)', '(0x[0-9a-f]+)', '(0x[0-9a-f]+)', '(0x[0-9a-f]+)', '(0x[0-9a-f]+)'\)")
RE_MEM = re.compile(r"^(ldr|ldrb|ldrh|str|strb|strh|ldrsw|ldur|stur)\s+(\w+), \[(\w+)(?:,\s*#(0x[0-9a-f]+))?\]$")
RE_DATA = re.compile(r"^add\s+(\w+), (\w+), data:([^@]+)@(0x[0-9a-f]+)$")


def blocks():
    cur = None
    for line in open(SIFT, encoding="utf-8"):
        line = line.rstrip("\n")
        m = RE_HEAD.match(line)
        if m:
            if cur:
                yield cur
            cur = dict(name=m.group(1), h24=int(m.group(3), 16), s24=int(m.group(4), 16),
                       h27=int(m.group(5), 16), s27=int(m.group(6), 16), pairs=[])
            continue
        if cur is None:
            continue
        if line.startswith("  - "):
            cur["pairs"].append([line[4:], None])
        elif line.startswith("  + ") and cur["pairs"] and cur["pairs"][-1][1] is None:
            cur["pairs"][-1][1] = line[4:]
    if cur:
        yield cur


def adrp_pages(m, va, size, reg):
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    out = []
    for ins in md.disasm(m.read(va, size) or b"", va):
        if ins.mnemonic == "adrp":
            parts = [p.strip() for p in ins.op_str.split(",")]
            if parts and parts[0] == reg:
                out.append(int(parts[1].lstrip("#"), 16))
    return sorted(set(out))


def bytes_at(m, va, n=48):
    b = m.read(va, n)
    return b


def main():
    m24, m27 = M.MachO(A.BIN24), M.MachO(BIN27)
    fx24, fx27 = FX.Fixups(A.BIN24), FX.Fixups(BIN27)
    allok = True
    for b in blocks():
        for a, c in b["pairs"]:
            if c is None:
                print(f"[{b['name']}] UNPAIRED - {a}")
                allok = False
                continue
            am, cm = RE_MEM.match(a), RE_MEM.match(c)
            if am and cm and am.group(1) == cm.group(1) and am.group(2) == cm.group(2) and am.group(3) == cm.group(3):
                reg = am.group(3)
                off24 = int(am.group(4) or "0", 16)
                off27 = int(cm.group(4) or "0", 16)
                p24 = adrp_pages(m24, b["h24"], b["s24"], reg)
                p27 = adrp_pages(m27, b["h27"], b["s27"], reg)
                ms = []
                ok = False
                for q in p24:
                    d24 = D.describe_va(m24, fx24, q + off24)
                    for r in p27:
                        d27 = D.describe_va(m27, fx27, r + off27)
                        if d24 == d27 and not d24.startswith("slot_data:") and not d24.startswith("data:"):
                            ms.append((hex(q + off24), hex(r + off27), d24))
                            ok = True
                print(f"[{b['name']}] MEM {a} -> {c} :: {'OK '+str(ms[:2]) if ok else 'CHECK pages24='+str([hex(x) for x in p24])+' pages27='+str([hex(x) for x in p27])}")
                if not ok:
                    allok = False
                continue
            dm, dc = RE_DATA.match(a), RE_DATA.match(c)
            if dm and dc and dm.group(1) == dc.group(1) and dm.group(2) == dc.group(2) and dm.group(3) == dc.group(3):
                va24, va27 = int(dm.group(4), 16), int(dc.group(4), 16)
                b24 = bytes_at(m24, va24)
                b27 = bytes_at(m27, va27)
                same = b24 == b27
                print(f"[{b['name']}] DATA {dm.group(3)}@24:{va24:#x} vs 27:{va27:#x} same_bytes={same} 24={b24[:32]!r}")
                if not same:
                    allok = False
                continue
            print(f"[{b['name']}] OTHER  - {a}  |  + {c}")
            allok = False
    print("ALL BENIGN:", allok)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
