import json, pathlib, collections, re
p = pathlib.Path('lab/snapshots/ma-parser-20261207-185846.json')
d = json.loads(p.read_text(encoding='utf-8'))
print('keys', list(d.keys()))
print('base', d.get('base_blob_bytes'), str(d.get('base_blob_sha256'))[:24])
print('counts', d.get('counts'))
print('final', d.get('final_state'))
rows = d.get('rows', [])
print('rows', len(rows))
c = collections.Counter()
for r in rows:
    detail = str(r.get('detail', ''))
    norm = re.sub(r'0x[0-9a-fA-F]+', '0xX', detail)
    norm = re.sub(r'\d+', 'N', norm)
    c[(r.get('kind'), norm[:110])] += 1
for k, v in c.most_common(40):
    print(f'{v:4} {k}')
print('--- exception / non-dict rows')
for r in rows:
    if r.get('kind') in ('exception', 'non-dict'):
        print(r)
print('--- value rows')
for r in rows:
    if str(r.get('kind', '')).startswith('value'):
        print(r)
