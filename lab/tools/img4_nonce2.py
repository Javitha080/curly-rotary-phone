"""Raw nonce search in .shsh2 tickets: does any ticket embed the LIVE apnonce
c4d72167..., the filename hash a24f227b..., or the historical nonces?"""
import plistlib, pathlib

P = pathlib.Path(r'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\<ECID>_iPhone13,2_d53gap_27.2.1-24B156_a24f227b7f81fe17290130f86667ef2bd90ef5a10a5181b65ae57dff146c9084.shsh2')

CANDIDATES = {
    'live(c4d72167)': 'c4d72167e96effe350eec9f64805d72a61711d76d5a4b0cd1d1a59331d114e1e',
    'filename(a24f227b)': 'a24f227b7f81fe17290130f86667ef2bd90ef5a10a5181b65ae57dff146c9084',
    'old-1(e94cc024)': 'e94cc024d9e87985298a0b322a8bd8867a4af03471bf4892fe05ed14c4e179c7',
    'old-2(564af2b3)': '564af2b3f54729272392469482d734b5ec941f36a5099a89848ae2f6f5c748e0',
    'old-3(32db35df)': '32db35df02c50bfa0c8376aee3e79d17711dcfac66cb0727b312264dd69115a6',
}

with open(P, 'rb') as f:
    pl = plistlib.load(f)

tickets = {'ApImg4Ticket': pl['ApImg4Ticket']}
if 'updateInstall' in pl:
    tickets['updateInstall/ApImg4Ticket'] = pl['updateInstall'].get('ApImg4Ticket')
if 'noNonce' in pl:
    tickets['noNonce/ApImg4Ticket'] = pl['noNonce'].get('ApImg4Ticket')
if 'BBTicket' in pl:
    tickets['BBTicket'] = pl['BBTicket']

for tname, tblob in tickets.items():
    if not tblob:
        continue
    print(f'\n{tname}: {len(tblob)} bytes')
    for cname, chex in CANDIDATES.items():
        needle = bytes.fromhex(chex)
        idx = tblob.find(needle)
        rev = tblob.find(needle[::-1])
        print(f'  {cname}: {"FOUND@" + str(idx) if idx >= 0 else ("FOUND-rev@" + str(rev) if rev >= 0 else "absent")}')

# dump every OCTET-ish 32-byte window preceded by 04 20 tag in ApImg4Ticket
t = pl['ApImg4Ticket']
i = 0
found = []
while True:
    i = t.find(b'\x04\x20', i)
    if i < 0:
        break
    found.append((i, t[i+2:i+34].hex()))
    i += 2
print(f'\nOCTET(32) candidates in ApImg4Ticket: {len(found)}')
for off, hx in found:
    tags = [c for c, v in CANDIDATES.items() if v == hx]
    print(f'  off={off} {hx} {"<<< " + tags[0] if tags else ""}')
