import sys
sys.path.insert(0, r'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\tools')
import fixups as F

for s in [0x1003d16f8, 0x1003d1668, 0x1003d17c8, 0x1003d17e0, 0x1003d17d0]:
    r = F.slot(s)
    print(f"slot 0x{s:08x}: {r}")
    if r and r[0] == 'rebase':
        print(f"   -> {F.cfstring_at(r[1])!r}")
