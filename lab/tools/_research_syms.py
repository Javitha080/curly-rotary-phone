import lief, pathlib, hashlib
for p in ('lab/pulled/kernelcache.24B156.bin','lab/pulled/kernelcache.24B156.research.bin'):
    b = lief.parse(p)
    syms = list(b.symbols)
    print(p, 'symbols', len(syms), 'sections', len(list(b.sections)))
    print('  first syms', [s.name for s in syms[:10]])
    print('  has symtab', b.has_symbol_tab if hasattr(b,'has_symbol_tab') else '?')
a=pathlib.Path('lab/pulled/kernelcache.24B156.bin').read_bytes()
r=pathlib.Path('lab/pulled/kernelcache.24B156.research.bin').read_bytes()
print('release', hashlib.sha256(a).hexdigest())
print('research', hashlib.sha256(r).hexdigest())
print('identical', a==r)
if len(a)==len(r):
    d=sum(1 for x,y in zip(a,r) if x!=y); print('diff bytes', d)
