#!/usr/bin/env python3
"""Function-level inventory and diff between two mobileactivationd builds.

usage: python a1p_funcs.py <bin27> [regex ...]
"""
from __future__ import annotations

import hashlib
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M  # noqa: E402

BIN24 = (
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)


def funcs(m: M.MachO) -> dict[str, dict]:
    text = next(s for s in m.sections if s["name"] == "__text")
    lo, hi = text["addr"], text["addr"] + text["size"]
    starts: dict[int, str] = {}
    for (name, n_type, n_sect, n_desc, value) in m.symbols:
        if (n_type & 0x0E) != 0x0E:  # N_SECT
            continue
        if not (lo <= value < hi) or not name:
            continue
        if name.startswith("l") or name.startswith("L"):
            continue
        starts.setdefault(value, name)
    rows = sorted(starts.items())
    out: dict[str, dict] = {}
    for i, (va, name) in enumerate(rows):
        end = rows[i + 1][0] if i + 1 < len(rows) else hi
        code = m.read(va, end - va) or b""
        out[name] = dict(
            va=va, size=end - va, end=end, sha1=hashlib.sha1(code).hexdigest()
        )
    return out


def main(argv):
    if len(argv) < 2:
        print(__doc__)
        return 2
    b27 = argv[1]
    pats = argv[2:]
    m24 = M.MachO(BIN24)
    m27 = M.MachO(b27)
    f24 = funcs(m24)
    f27 = funcs(m27)
    t24 = next(s for s in m24.sections if s["name"] == "__text")
    t27 = next(s for s in m27.sections if s["name"] == "__text")
    print(f"24B156: __text {t24['addr']:#x}+{t24['size']:#x}  symbols {len(f24)}  size {os.path.getsize(BIN24)}")
    print(f"27.3:   __text {t27['addr']:#x}+{t27['size']:#x}  symbols {len(f27)}  size {os.path.getsize(b27)}")
    common = sorted(set(f24) & set(f27))
    only24 = sorted(set(f24) - set(f27))
    only27 = sorted(set(f27) - set(f24))
    same = [n for n in common if f24[n]["sha1"] == f27[n]["sha1"]]
    changed = [n for n in common if f24[n]["sha1"] != f27[n]["sha1"]]
    resized = [n for n in changed if f24[n]["size"] != f27[n]["size"]]
    moved = [n for n in common if f24[n]["va"] != f27[n]["va"]]
    print(f"common {len(common)}  identical {len(same)}  changed {len(changed)} (resized {len(resized)})  moved {len(moved)}")
    print(f"only24 {len(only24)}  only27 {len(only27)}")
    for title, lst in (("ONLY 24", only24), ("ONLY 27", only27)):
        if lst:
            print(f"--- {title} ({len(lst)}) ---")
            for n in lst:
                src = f24 if title == "ONLY 24" else f27
                print(f"  {n} @ {src[n]['va']:#x} size {src[n]['size']:#x}")
    if pats:
        rx = re.compile("|".join(pats))
        print("--- targets ---")
        for n in sorted(set(f24) | set(f27)):
            if not rx.search(n):
                continue
            a = f24.get(n)
            b = f27.get(n)
            sa = f"{a['va']:#x} sz={a['size']:#x}" if a else "absent"
            sb = f"{b['va']:#x} sz={b['size']:#x}" if b else "absent"
            status = "?"
            if a and b:
                status = "same" if a["sha1"] == b["sha1"] else "CHANGED"
            print(f"  {status:8s} {n}\n      24: {sa}\n      27: {sb}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
