import pathlib
src=pathlib.Path(r'C:\3uTools\iPhone13,2,iPhone13,3_27.2.1_24B156_Restore\Firmware\141-10105-224.dmg.aea.mtree').read_bytes()
offs=[]; start=0
while True:
    i=src.find(b'bvx2', start)
    if i<0: break
    offs.append(i); start=i+1
print('bvx2 count', len(offs))
print('first 20', [hex(x) for x in offs[:20]])
print('last 5', [hex(x) for x in offs[-5:]])
print('gaps first 20', [offs[i+1]-offs[i] for i in range(min(19,len(offs)-1))])
print('tail bytes', src[-32:].hex(' '))
# search first decompressed chunk
p=pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\os-mtree.24B156.txt').read_bytes()
for pat in (b'mobileactivation', b'lockdownd', b'Setup.app', b'activation', b'MobileActivation'):
    idx=[]; s=0
    while True:
        i=p.find(pat,s)
        if i<0: break
        idx.append(i); s=i+1
    print(pat, len(idx), [hex(x) for x in idx[:5]])
# extract printable strings around PATP
import re
ss=[(m.start(), m.group().decode('latin-1')) for m in re.finditer(rb'[ -~]{4,}', p)]
print('strings', len(ss))
for off,s in ss[:40]:
    print(hex(off), s[:120])
