import json, pathlib, collections
d=json.loads(pathlib.Path('cve/catalog.json').read_text(encoding='utf-8'))
print('counts', json.dumps(d['counts'], indent=1))
print('releases', json.dumps(d['releases'], indent=1)[:800])
recs=d['cves']
byrel=collections.Counter(r['fixed_in'] for r in recs)
print('by fixed_in', byrel)
comps=collections.Counter(r['component'] for r in recs)
print('components', len(comps))
for c,n in comps.most_common(40): print(f'  {n:3d} {c}')
print('\nKernel/activation-adjacent components:')
keys=('kernel','amfi','image4','sep','usb','bluetooth','baseband','lockdown','activation','sandbox','crypto','apfs','nvme','pci','iokit','driver','filesystem','webkit','network','tcp','wi-fi','wifi')
for r in recs:
    c=r['component'].lower()
    if any(k in c for k in keys):
        print(f"  {r['cve']:18} {r['fixed_in']:8} {r['component']:40} {r['impact'][:80]}")
