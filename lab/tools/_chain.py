import json, re, glob
p = sorted(glob.glob(r'lab\snapshots\fuzz-ma2-*.json'))[-1]
res = json.load(open(p, encoding='utf-8'))
print('snapshot:', p)

def chain(s):
    # pull the sequence of Code=-N "description" pairs
    return re.findall(r'Code=(-?\d+)\s+\\"([^"\\]+)\\"', s)

for r in res['rounds']:
    resp = r['resp']
    ch = chain(resp)
    if ch:
        desc = ' <- '.join(f'[{c}] {d}' for c, d in ch)
    else:
        desc = resp.replace('\n',' ')[:160]
    print(f"\n[{r['i']:2d}] {r['cmd']} / {r['label']}")
    print(f"     {desc}")
