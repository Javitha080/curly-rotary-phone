import lief
p = 'lab/pulled/ramdisk/usr/local/bin/restored_external'
b = lief.parse(p)
secs = list(b.sections)
print('sections', len(secs))
for s in secs:
    if s.name in ('__cstring','__objc_classname','__objc_methname','__objc_propname','__objc_const','__text','__const'):
        print(s.name, hex(s.virtual_address), hex(s.offset), hex(s.size), s.type)
print('segments')
for seg in b.segments:
    print(seg.name, hex(seg.virtual_address), hex(seg.file_offset), hex(seg.virtual_size), hex(seg.physical_size))
print('symbols', len(b.symbols))
