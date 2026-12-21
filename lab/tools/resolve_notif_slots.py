import sys
sys.path.insert(0, r'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\tools')
import fixups as F

slots = [0x1003d1410, 0x1003d1418, 0x1003d13f0, 0x1003d1420, 0x1003d1400, 0x1003d13f8, 0x1003d1408]
for s in slots:
    r = F.slot(s)
    print(f"slot 0x{s:08x}: {r}")
    if r and r[0] == 'rebase':
        tgt = r[1]
        sval = F.cfstring_at(tgt)
        print(f"   target 0x{tgt:08x}  cfstring={sval!r}")
