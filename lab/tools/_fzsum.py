import json, re
p = r'lab\logs\fuzz-ma-20261209-140940.jsonl'
lines = open(p, encoding='utf-8', errors='replace').read().splitlines()
ma = [l for l in lines if 'mobileactivationd' in l]
print(f'total {len(lines)}  ma {len(ma)}')
print('--- distinct ma messages (deduped) ---')
seen = {}
for l in ma:
    # strip timestamp/pid to dedupe
    key = re.sub(r'^\S+\s+', '', l)
    key = re.sub(r'\b\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\.\d+\b', '<ts>', key)
    key = re.sub(r'\b\d+\.\d+\b', '<n>', key)
    seen[key] = seen.get(key, 0) + 1
for k, c in sorted(seen.items(), key=lambda kv: -kv[1])[:40]:
    print(f'  x{c:3d}  {k[:240]}')
