import sys
sys.path.insert(0, 'lab/tools')
import fixups

base = 0x1003f3f40
for i in range(0, 0x200, 8):
    va = base + i
    s = fixups.slot(va)
    cf = fixups.cfstring_at(va)
    print("0x%x slot=%s cf=%r" % (va, s, cf))
