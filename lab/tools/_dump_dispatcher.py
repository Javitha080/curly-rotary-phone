"""Dump CFString literals from the lockdown dispatcher data region 0x1003f4000..0x1003f4400."""
import fixups
import qdis

lo, hi = 0x1003f4000, 0x1003f4400
for name, vm, vs, fo, fs in qdis.SEG:
    if vm <= lo < vm + fs:
        raw = qdis.RAW[fo + (lo - vm):fo + (hi - vm)]
        for i in range(0, len(raw), 8):
            va = lo + i
            s = fixups.slot(va)
            if s and s[0] == "bind" and "ConstantString" in str(s[1]):
                txt = fixups.cfstring_at(va)
                print("0x%x bind class=%s ordinal=%s -> %r" % (va, s[1], s[2] if len(s) > 2 else "", txt))
        break
