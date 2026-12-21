"""Parse the workspace .shsh2 (tsschecker-style plist): generator, ApNonce,
ticket components, and compare against live ApNonce c4d72167..."""
import plistlib, pathlib, hashlib

P = pathlib.Path(r'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\<ECID>_iPhone13,2_d53gap_27.2.1-24B156_a24f227b7f81fe17290130f86667ef2bd90ef5a10a5181b65ae57dff146c9084.shsh2')
LIVE_NONCE = 'c4d72167e96effe350eec9f64805d72a61711d76d5a4b0cd1d1a59331d114e1e'

with open(P, 'rb') as f:
    pl = plistlib.load(f)

print(f'top keys: {list(pl.keys())}')

def walk(obj, path=''):
    if isinstance(obj, dict):
        for k, v in obj.items():
            walk(v, f'{path}/{k}')
    elif isinstance(obj, list):
        for i, v in enumerate(obj):
            walk(v, f'{path}[{i}]')
    elif isinstance(obj, (bytes, bytearray)):
        h = hashlib.sha256(obj).hexdigest()[:16]
        print(f'  BYTES {path}: len={len(obj)} sha256:{h}')
    else:
        s = repr(obj)
        if len(s) > 150:
            s = s[:150] + '...'
        print(f'  {path}: {s}')

walk(pl)

# explicit checks
def find(obj, key, out):
    if isinstance(obj, dict):
        for k, v in obj.items():
            if k == key:
                out.append(v)
            find(v, key, out)
    elif isinstance(obj, list):
        for v in obj:
            find(v, key, out)

for key in ('ApNonce', 'generator', 'Generator', 'ApECID', 'ECID', 'ProductType', 'BuildVersion', 'ProductVersion'):
    hits = []
    find(pl, key, hits)
    for h in hits[:5]:
        if isinstance(h, (bytes, bytearray)):
            print(f'[find] {key}: {h.hex()}')
        else:
            print(f'[find] {key}: {h!r}')

nonce_hits = []
find(pl, 'ApNonce', nonce_hits)
for h in nonce_hits:
    hv = h.hex() if isinstance(h, (bytes, bytearray)) else str(h)
    print(f'nonce match vs live: {hv.lower() == LIVE_NONCE} ({hv[:24]}...)')
