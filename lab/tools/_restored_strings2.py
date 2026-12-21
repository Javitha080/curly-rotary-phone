import re, pathlib
data = pathlib.Path('lab/pulled/ramdisk/usr/local/bin/restored_external').read_bytes()
ss = [(m.start(), m.group().decode('utf-8','replace')) for m in re.finditer(rb'[ -~]{3,}', data)]
# print all strings in class/message region
for lo, hi in ((0x1c8000, 0x1d2000), (0x22a000, 0x22b000), (0x2bd000, 0x2bf000), (0x308000, 0x309500)):
    print(f'===== {lo:x}-{hi:x} =====')
    for off, s in ss:
        if lo <= off < hi:
            print(f'{off:08x} {s[:220]}')
