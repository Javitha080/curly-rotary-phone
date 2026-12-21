import sys, struct, json
sys.path.insert(0, 'lab/tools')
import ipsw_index as I

s = I.requests.Session()
size, entries = I.get_entries(s, I.URL)
for name in ('141-10105-224.dmg.aea', '141-08646-234.dmg.aea'):
    e = I.find_entry(entries, name)
    off = I.entry_data_offset(s, I.URL, e)
    head = I.fetch_range(s, I.URL, off, off + 0x1000 - 1)
    print('=' * 70)
    print(name, 'data_off', off, 'csize', e['csize'])
    print(head[:0x120].hex(' '))
    # printable map
    for i in range(0, 0x120, 16):
        chunk = head[i:i+16]
        print(f'{i:04x}  ' + ' '.join(f'{b:02x}' for b in chunk) + '  ' + ''.join(chr(b) if 32 <= b < 127 else '.' for b in chunk))
