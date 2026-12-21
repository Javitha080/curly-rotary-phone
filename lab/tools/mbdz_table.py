import sys, pathlib, collections
sys.path.insert(0, r'lab\tools')
import fixups as F

TAB = 0x1003e7808
ents = []
for i in range(256):
    s = F.slot(TAB + i * 8)
    if not s:
        ents.append((i, None, 'none'))
    elif s[0] == 'auth':
        ents.append((i, s[1], 'auth'))
    elif s[0] == 'rebase':
        ents.append((i, s[1], 'rebase'))
    else:
        ents.append((i, None, str(s)))

auth = [(i, a) for i, a, k in ents if k == 'auth']
print('auth count', len(auth), 'distinct', len(set(a for _, a in auth)))
addrs = sorted(set(a for _, a in auth))
print('min', hex(addrs[0]), 'max', hex(addrs[-1]))
print('page histogram:')
for k, v in collections.Counter(hex(a >> 12) for a in addrs).most_common(40):
    print(' ', k, v)
print('gaps > 0x10000:')
prev = None
for a in addrs:
    if prev is not None and a - prev > 0x10000:
        print('  %x -> %x (gap %x)' % (prev, a, a - prev))
    prev = a

# dump raw table bytes
off = F.va2off(TAB)
raw = F.RAW
print('raw table at file off', hex(off), raw[off:off+32].hex())
print('t1@0x1003a3880:', raw[F.va2off(0x1003a3880):F.va2off(0x1003a3880)+16].hex())
print('t2@0x1003a3980:', raw[F.va2off(0x1003a3980):F.va2off(0x1003a3980)+16].hex())

# entry 0 function bytes
a0 = auth[0][1]
o = F.va2off(a0)
print('entry0 target %x off %x bytes %s' % (a0, o, raw[o:o+32].hex()))

# print mapping i -> target for first 40
for i, a, k in ents[:40]:
    print(i, k, hex(a) if isinstance(a, int) else a)
