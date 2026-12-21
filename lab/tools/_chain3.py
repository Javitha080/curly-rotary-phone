import json, glob, re

def chains(resp: str) -> str:
    # pull every Code=-N "description" out of the repr-escaped blob
    out = []
    for m in re.finditer(r'Code=(-?\d+)\s*\\"', resp):
        seg = resp[m.end():m.end()+240]
        end = seg.find('\\"')
        desc = seg[:end] if end >= 0 else seg[:80]
        out.append(f'[{m.group(1)}] {desc}')
    if not out:
        # fall back: NSLocalizedDescription = "...";
        for m in re.finditer(r'NSLocalizedDescription\s*=\s*"?([^";\\]{5,90})', resp):
            out.append(m.group(1))
    return '  <-  '.join(out) if out else resp.replace('\\n', ' ')[:150]

p = sorted(glob.glob(r'lab\snapshots\nonce-probe-*.json'))[-1]
res = json.load(open(p, encoding='utf-8'))
print('=== NONCE PROBE', p, '===')
for s in res['steps']:
    print(f"\n[{s['i']:2d}] {s['label']}")
    print('    ', chains(s['resp']))

p2 = sorted(glob.glob(r'lab\snapshots\fuzz-ma2-*.json'))[-1]
res2 = json.load(open(p2, encoding='utf-8'))
print('\n\n=== ROUND-2 HandleActivationInfoWithSession entries ===')
for s in res2['rounds']:
    if s['cmd'] == 'HandleActivationInfoWithSessionRequest':
        print(f"\n[{s['i']:2d}] {s['label']}")
        print('    ', chains(s['resp']))
