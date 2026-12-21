import re, pathlib
data = pathlib.Path('lab/pulled/ramdisk/usr/local/bin/restored_external').read_bytes()
for m in re.finditer(rb'[ -~]{4,}', data):
    s = m.group().decode('utf-8','replace')
    if re.search(r'WKMS|AEAAuth|AEAWrappedDiskImage|wkms', s):
        print(hex(m.start()), s[:250])
