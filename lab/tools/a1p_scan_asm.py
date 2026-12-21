#!/usr/bin/env python3
"""Scan disasm/*.asm and logs for given substrings; print counts per file."""
import glob
import os
import sys

for pat in sys.argv[1:]:
    hits = []
    for f in glob.glob(r"lab\disasm\*.asm") + glob.glob(r"lab\disasm\*.txt"):
        try:
            t = open(f, encoding="utf-8", errors="replace").read()
        except OSError:
            continue
        if pat in t:
            hits.append((os.path.basename(f), t.count(pat)))
    print(pat, hits[:40])
