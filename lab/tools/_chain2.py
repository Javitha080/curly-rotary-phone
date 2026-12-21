import json, glob, re
p = sorted(glob.glob(r'lab\snapshots\fuzz-ma2-*.json'))[-1]
res = json.load(open(p, encoding='utf-8'))

def decode(resp):
    # resp is a repr() string; unescape it to readable text
    try:
        return eval(resp) if resp.startswith('{') else resp
    except Exception:
        return resp

for want in (1, 4, 11, 17, 22):
    r = next(x for x in res['rounds'] if x['i'] == want)
    print('='*80)
    print(f"[{r['i']}] {r['cmd']} / {r['label']}")
    v = decode(r['resp'])
    if isinstance(v, dict):
        for k, val in v.items():
            print(f"  {k}:")
            print('   ', str(val).replace('\\n', '\n    '))
    else:
        print('  ', str(v))
