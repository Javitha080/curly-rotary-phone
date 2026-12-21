import lief, struct
p = 'lab/pulled/ramdisk/usr/local/bin/restored_external'
b = lief.parse(p)
secs = {s.name: s for s in b.sections}
cf = secs['__cfstring']; data = bytes(cf.content)
target_low = 0x0020fc5a
entries = []
for i in range(0, len(data)-32+1, 32):
    ptr = struct.unpack_from('<Q', data, i+0x18)[0]
    if (ptr & 0xffffffff) == target_low:
        entries.append((i, i+0x18, ptr))
        print('CFString entry at section off', hex(i), 'va', hex(cf.virtual_address+i), 'ptr', hex(ptr))
        print(' entry bytes', data[i:i+32].hex(' '))
        print(' cstring', data[i+0x18:i+0x20].hex(' '))
print('entries', len(entries))
# decode all dict obj entries
for secname in ('__objc_dictobj','__objc_arrayobj','__objc_arraydata'):
    s = secs[secname]; d = bytes(s.content)
    print(f'=== {secname} va={s.virtual_address:#x} size={len(d):#x}')
    # print pointer values at 8-byte aligned offsets
    for i in range(0, len(d)-8+1, 8):
        v = struct.unpack_from('<Q', d, i)[0]
        low = v & 0xffffffff
        if low == 0x0020fc5a or low == 0x0020fc70 or low == 0x0020fc23 or low == 0x0020fb44:
            print(f'  off {i:#x} va {hex(s.virtual_address+i)} raw {hex(v)} low {hex(low)}')
