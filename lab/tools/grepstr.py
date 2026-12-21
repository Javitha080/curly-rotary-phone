"""Grep C strings in mobileactivationd by substring (ASCII, min 4 chars)."""
from __future__ import annotations

import re
import sys

import qdis

needle = sys.argv[1]
pat = re.compile(re.escape(needle), re.IGNORECASE)
raw = qdis.RAW
for name, vm, vs, fo, fs in qdis.SEG:
    if name != "__TEXT":
        continue
    data = raw[fo:fo + fs]
    for m in re.finditer(rb"[\x20-\x7e]{4,}", data):
        try:
            s = m.group().decode("utf-8")
        except UnicodeDecodeError:
            continue
        if pat.search(s):
            print("0x%x %r" % (vm + m.start(), s[:200]))
