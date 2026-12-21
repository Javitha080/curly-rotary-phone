import re, pathlib
for f in ('lab/pulled/ramdisk/usr/local/bin/restored_external','lab/pulled/ramdisk/usr/lib/libAppleArchive.dylib'):
    data = pathlib.Path(f).read_bytes()
    print('='*30, f)
    for m in re.finditer(rb'[ -~]{3,}', data):
        s = m.group().decode('utf-8','replace')
        if re.search(r'hactivate|Hactivate|activation|Activation|BrickState|DataArk|MobileActivation|should_h', s):
            print(f'{m.start():08x} {s[:220]}')
