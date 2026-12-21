#!/usr/bin/env python3
"""Classify a1p_diff_all.txt entries and emit exact counts + per-function classes."""
from __future__ import annotations

import re
from collections import Counter

SRC = r"lab\logs\a1p_diff_all.txt"
OUT = r"lab\logs\a1p_diff_classify.txt"
HDR = re.compile(
    r"^### (.*?): (IDENTICAL \(normalised\)|DIFF)\s+24@(0x[0-9a-f]+)(?: sz=(0x[0-9a-f]+))?\s+27@(0x[0-9a-f]+)(?: sz=(0x[0-9a-f]+))?"
)


def instr(line: str) -> str:
    m = re.search(r": (.*)$", line)
    return m.group(1).strip() if m else line.strip()


def line_num_only(l: str) -> bool:
    return bool(re.match(r"mov w\d+, #0x[0-9a-f]+$", l))


def main():
    with open(SRC, encoding="utf-8", errors="replace") as f:
        rows = f.read().splitlines()
    entries = []
    cur = None
    for ln in rows:
        m = HDR.match(ln)
        if m:
            if cur:
                entries.append(cur)
            cur = dict(name=m.group(1), kind=m.group(2), v24=m.group(3), s24=m.group(4),
                       v27=m.group(5), s27=m.group(6), lines=[])
            continue
        if cur is not None and (ln.startswith("  - ") or ln.startswith("  + ")):
            cur["lines"].append(ln)
    if cur:
        entries.append(cur)

    diffs = [e for e in entries if e["kind"] == "DIFF"]
    ident = len(entries) - len(diffs)
    out = [f"total entries: {len(entries)}  identical: {ident}  diff: {len(diffs)}"]
    line_only, other = [], []
    for e in diffs:
        ins = [instr(x[4:]) for x in e["lines"]]
        if ins and all(line_num_only(x) for x in ins):
            e["cls"] = "LINE_IMM_ONLY"
            line_only.append(e)
        else:
            e["cls"] = "OTHER"
            other.append(e)
    out.append(f"LINE_IMM_ONLY (mov wN,#line immediates only): {len(line_only)}")
    out.append(f"OTHER: {len(other)}")
    out.append("")
    out.append("=== LINE_IMM_ONLY functions ===")
    for e in line_only:
        out.append(f"  {e['name']}  24@{e['v24']} 27@{e['v27']}  si={len(e['lines'])//2}")
    out.append("")
    out.append("=== OTHER functions (non-line-immediate deltas) ===")
    for e in other:
        out.append(f"### {e['name']}  24@{e['v24']} 27@{e['v27']}  difflines={len(e['lines'])}")
        for x in e["lines"]:
            out.append("  " + x.strip())
        out.append("")
    text = "\n".join(out) + "\n"
    with open(OUT, "w", encoding="utf-8") as f:
        f.write(text)
    print("\n".join(out[:28]))
    print(f"... full -> {OUT}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
