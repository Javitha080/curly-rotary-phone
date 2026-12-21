import sys
sys.path.insert(0, 'lab/tools')
import ipsw_index as I
s = I.requests.Session()
size, entries = I.get_entries(s, I.URL)
for name in ('141-10105-224.dmg.aea','141-08646-234.dmg.aea'):
    e = I.find_entry(entries, name)
    off = I.entry_data_offset(s, I.URL, e)
    head = I.fetch_range(s, I.URL, off, off+255)
    print(name, 'csize', e['csize'], 'head', head[:16].hex(), repr(head[:120]))
