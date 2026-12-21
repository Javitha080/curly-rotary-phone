import re, pathlib
p = pathlib.Path('lab/pulled/ramdisk/usr/local/bin/restored_external')
data = p.read_bytes()
ss = [(m.start(), m.group().decode('utf-8','replace')) for m in re.finditer(rb'[ -~]{4,}', data)]
keys = ('GetFile','ReadFile','Download','Upload','Transfer','Restore','Command','Request','Response','Copy','Pull','Push','File','Send','Receive','Stream','Path','Volume','Mount','Decrypt','AEA','WKMS','Shell','Exec','Run')
for off, s in ss:
    if any(k in s for k in keys) and len(s) < 200:
        print(f'{off:08x} {s}')
