import json, pathlib, sys
old = json.loads(pathlib.Path('lab/pulled/kc-24A446.kexts.json').read_text(encoding='utf-8'))
new = json.loads(pathlib.Path('lab/pulled/kc-24B156.kexts.json').read_text(encoding='utf-8'))
o = {k['name']: k for k in old['kexts']}
n = {k['name']: k for k in new['kexts']}
changed = []
for name in sorted(set(o)|set(n)):
    a, b = o.get(name), n.get(name)
    if not a or not b:
        changed.append({'name': name, 'status': 'added' if b else 'removed'}); continue
    secs = {}
    for s in set(a['hashes'])|set(b['hashes']):
        if a['hashes'].get(s) != b['hashes'].get(s):
            secs[s] = True
    if a['sha256_text'] != b['sha256_text'] or secs:
        changed.append({'name': name, 'status': 'modified', 'sections': sorted(secs),
                        'text_blob': a['sha256_text'] != b['sha256_text']})
print('kexts old', len(o), 'new', len(n), 'changed', len(changed))
code = [c for c in changed if '__TEXT_EXEC,__text' in c.get('sections',[])]
print('code-changed', len(code))
for c in changed:
    if c['status'] != 'modified':
        print(f"  {c['status']:8} {c['name']}")
    else:
        print(f"  modified {c['name']:60} {','.join(c['sections']) or 'text-blob'}")
pathlib.Path('lab/pulled/kc-changes-24A446-24B156.json').write_text(json.dumps({'changed':changed}, indent=1)+'\n', encoding='utf-8')
