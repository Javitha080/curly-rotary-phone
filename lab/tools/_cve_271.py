import json, pathlib
raw=pathlib.Path('cve/catalog.json').read_text(encoding='utf-8')
d=json.loads(raw)
print(type(d), list(d)[:8] if isinstance(d,dict) else len(d))
recs = d if isinstance(d,list) else d.get('cves') or d.get('records') or []
print('records', len(recs))
ids=['CVE-2026-113968','CVE-2026-113963','CVE-2026-113970','CVE-2026-111497','CVE-2026-113965','CVE-2026-113964','CVE-2026-113961','CVE-2026-113960','CVE-2026-113969']
for r in recs:
    cid=r.get('cve') or r.get('id') or r.get('CVE')
    if cid in ids:
        print('='*20, cid)
        print(json.dumps(r, indent=1)[:1600])
