import lief, struct
p = 'lab/pulled/ramdisk/usr/local/bin/restored_external'
b = lief.parse(p)
secs = {s.name: s for s in b.sections}
cf = secs['__cfstring']; data = bytes(cf.content)
targets = {
    'ShouldHactivate': 0x10020fc5a,
    'mobileactivationd': 0x10020fc70,
    'allow-hactivation': 0x10020fc23,
    'hactivateoff': 0x10020fb44,
    'disable-hactivation-ma': 0x10020fb6a,
    'DisableHactivation': 0x100210032,
}
for name, tva in targets.items():
    low = tva & 0xffffffff
    print(f'=== {name} va={tva:#x} low={low:#x}')
    found = 0
    for i in range(0, len(data)-32+1, 32):
        ptr = struct.unpack_from('<Q', data, i+0x10)[0]
        if (ptr & 0xffffffff) == low:
            found += 1
            print('  CF entry off', hex(i), 'va', hex(cf.virtual_address+i), 'ptr', hex(ptr), 'len', struct.unpack_from('<Q', data, i+0x18)[0])
            print('  bytes', data[i:i+32].hex(' '))
    print('  count', found)
# also search all sections for low4 pattern
for s in b.sections:
    d = bytes(s.content)
    pat = struct.pack('<I', 0x0020fc5a)
    c = d.count(pat)
    if c:
        print('pattern 0020fc5a in', s.name, 'count', c)
        i = d.find(pat)
        print(' at', hex(i), 'context', d[max(0,i-16):i+24].hex(' '))
