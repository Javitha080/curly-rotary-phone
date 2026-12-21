import sys, json
sys.path.insert(0, 'lab/tools')
import ipsw_index as I
s = I.requests.Session()
url = I.URL
size = 11505867154
tail = I.fetch_range(s, url, size-65536, size-1)
loc = tail.rfind(b"PK\x06\x07")
z64_off = I.struct.unpack_from("<Q", tail, loc+8)[0]
z64 = I.fetch_range(s, url, z64_off, z64_off+55)
import struct
_,_,_,_,_,_,_,total,cd_size,cd_off = struct.unpack_from("<IQHHIIQQQQ", z64, 0)
dirb = I.fetch_range(s, url, cd_off, cd_off+cd_size-1)
es = I.parse_central_simple(dirb)
print('entries', len(es))
for e in sorted(es, key=lambda x: -x['usize'])[:15]:
    print(f"{e['usize']/1e9:7.3f} GB usize  {e['csize']/1e9:7.3f} GB csize  m={e['method']} off={e['offset']}  {e['name']}")
print('--- dmg raw ---')
for e in es:
    if e['name'].endswith('.dmg'):
        print(e)
