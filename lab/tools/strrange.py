"""Dump printable C strings between two __TEXT VAs."""
from __future__ import annotations

import re
import sys

import qdis

lo = int(sys.argv[1], 16)
hi = int(sys.argv[2], 16)
for name, vm, vs, fo, fs in qdis.SEG:
    if name != "__TEXT":
        continue
    if not (vm <= lo < vm + fs):
        continue
    data = qdis.RAW[fo + (lo - vm):fo + (hi - vm)]
    for m in re.finditer(rb"[\x20-\x7e]{3,}", data):
        print("0x%x %r" % (lo + m.start(), m.group().decode("utf-8", "replace")))
