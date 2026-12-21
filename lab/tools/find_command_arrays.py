"""Find NSConstantArray literals in __DATA_CONST and print their string elements."""
from __future__ import annotations

import struct

import fixups
import qdis

for name, vm, vs, fo, fs in qdis.SEG:
    if name != "__DATA_CONST":
        continue
    data = qdis.RAW[fo:fo + fs]
    for i in range(0, len(data) - 16, 8):
        va = vm + i
        s = fixups.slot(va)
        if s and s[0] == "bind" and "NSConstantArray" in str(s[1]):
            count = struct.unpack_from("<Q", data, i + 8)[0]
            if not (0 < count <= 200):
                continue
            elems = []
            ok = True
            for k in range(count):
                es = fixups.slot(va + 16 + 8 * k)
                if not es or es[0] != "rebase":
                    ok = False
                    break
                txt = fixups.cfstring_at(es[1])
                elems.append(txt)
            if ok and elems and all(e is not None for e in elems):
                joined = " | ".join(e[:40] for e in elems)
                if "Request" in joined or "Activation" in joined:
                    print("array @0x%x count=%d: %s" % (va, count, joined[:600]))
