import json
d = json.load(open('lab/snapshots/afc-gate-20261207-185315.json', encoding='utf-8'))
print('=== crashreportcopymobile ===')
for x in d:
    if x['test'].startswith('com.apple.crashreportcopymobile'):
        print(json.dumps(x)[:340])
print('=== trav ===')
for x in d:
    if x['test'].startswith('trav') or ('trav' in x['test']):
        print(json.dumps(x)[:340])
print('=== other keys ===')
for x in d:
    t = x['test']
    if not t.startswith('com.apple.afc') and not t.startswith('com.apple.crashreportcopymobile') and not t.startswith('trav'):
        print(json.dumps(x)[:300])
