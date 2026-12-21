import lief, struct
p = 'lab/pulled/ramdisk/usr/local/bin/restored_external'
b = lief.parse(p)
print('has chained_fixups', hasattr(b,'chained_fixups'), getattr(b,'chained_fixups',None))
print('has dyld_info', hasattr(b,'dyld_info'), getattr(b,'dyld_info',None))
print('has relocations', hasattr(b,'relocations'), len(list(b.relocations)) if hasattr(b,'relocations') else None)
print('has bindings', hasattr(b,'bindings'), len(list(b.bindings)) if hasattr(b,'bindings') else None)
raw = open(p,'rb').read()
for secname in ('__cfstring','__const','__objc_dictobj','__objc_arrayobj','__objc_arraydata','__objc_intobj'):
    s = [x for x in b.sections if x.name == secname]
    for sec in s:
        data = bytes(sec.content)
        print(f'--- {secname} va={sec.virtual_address:#x} off={sec.offset:#x} size={len(data):#x}')
        print(data[:96].hex(' '))
        # count occurrences of the low 4 bytes of target VA
        for label, va in (('ShouldHactivate',0x10020fc5a), ('com.apple.mobileactivationd',0x10020fc70)):
            low = struct.pack('<I', va & 0xffffffff)
            print(label, 'low4 occurrences', data.count(low), 'full8', data.count(struct.pack('<Q', va)))
