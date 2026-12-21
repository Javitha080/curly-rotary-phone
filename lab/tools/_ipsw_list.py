import json, requests
r = requests.get('https://api.ipsw.me/v4/device/iPhone13,2?type=ipsw', timeout=60)
print(r.status_code)
d = r.json()
print(d.get('name'), d.get('identifier'))
for f in d.get('firmwares', []):
    if f.get('version','').startswith('27'):
        print(f.get('version'), f.get('buildid'), f.get('signed'), f.get('size'), f.get('url'))
